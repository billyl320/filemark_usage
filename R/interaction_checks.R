#!/usr/bin/env Rscript
# interaction_checks.R: checks of the arm x tier interaction tests (revision R1, FileMark
# round 2, 2026-10-23; ADDED after the results were known, not pre-registered).
#
# With two arms, the split-plot interaction test (tasks as whole plots, arm within task) is
# the same as a one-way ANOVA of the task-level differences d_i = (treatment - control mean
# of task i) across the six tiers; the script verifies that the two F values agree. The
# pre-registered F test assumes normal differences with equal variance in every tier. The
# checks: Fligner-Killeen test of equal variances, Shapiro-Wilk test of the residuals, Welch's
# ANOVA (unequal variances allowed), a permutation test of the tier effect on the differences
# (100,000 permutations of the tier labels; FileMark round 3 made it the primary test, because
# the F test's equal-variance assumption fails), and Kruskal-Wallis on the differences. The last
# replaces the earlier rank-transform check, which ranked the 72 cell means and refitted the
# split-plot model, an approach that is unreliable for interaction tests.
#
# Units: main experiment pooled over models and per model (strict and lenient correctness,
# output tokens on the log scale); contract control (edit-block contract on all six tiers)
# per model. Holm across models within each outcome, local models only for the contract
# control (its confirmatory scope).
#
#   Rscript R/interaction_checks.R
# Writes results/interaction_checks/{checks.csv,tier_limits.csv,report.txt}.

setwd(normalizePath("."))
OUT <- "results/interaction_checks"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
set.seed(20261023)
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
LOCAL <- c("qwen2.5-coder:14b", "qwen3-coder:30b", "llama3.1:latest", "gemma3:27b", "gemma4:26b")
HOSTED <- c("claude-opus", "claude-sonnet")
B <- 100000

f_stat <- function(y, g) { k <- nlevels(g); n <- length(y); mu <- mean(y)
  m <- tapply(y, g, mean); nn <- tapply(y, g, length)
  ssb <- sum(nn * (m - mu)^2); ssw <- sum((y - m[as.integer(g)])^2)
  (ssb / (k - 1)) / (ssw / (n - k)) }
checks <- function(y, tier) {
  g <- factor(tier); na <- c(F = NA, p_F = NA, p_welch = NA, p_perm = NA, p_kw = NA, p_fligner = NA, p_shapiro = NA, sd_min = NA, sd_max = NA)
  if (length(unique(round(y, 12))) < 2) return(na)
  F0 <- f_stat(y, g); p_F <- pf(F0, nlevels(g) - 1, length(y) - nlevels(g), lower.tail = FALSE)
  Fp <- vapply(seq_len(B), function(b) f_stat(y, g[sample.int(length(g))]), 0)
  sds <- tapply(y, g, sd)
  c(F = F0, p_F = p_F,
    p_welch = tryCatch(suppressWarnings(oneway.test(y ~ g, var.equal = FALSE)$p.value), error = function(e) NA),
    p_perm = (sum(Fp >= F0 - 1e-12) + 1) / (B + 1), p_kw = kruskal.test(y ~ g)$p.value,
    p_fligner = fligner.test(y ~ g)$p.value,
    p_shapiro = { r <- y - tapply(y, g, mean)[as.integer(g)]; if (length(unique(round(r, 12))) < 3) NA else shapiro.test(r)$p.value },
    sd_min = min(sds), sd_max = max(sds))
}

# ---- main experiment: task-level differences per model and pooled over models ---------
main <- rd("results/results_main_agentic_r1.csv"); len <- rd("results/rescore_lenient_main_r1.csv")
main$cor_l <- as.integer(len$run_status[match(main$run_id, len$run_id)] == "correct")
main$cor_s <- as.integer(main$run_status == "correct"); main$ltok <- log(main$out_tokens + 1)
cell <- aggregate(cbind(ltok, cor_s, cor_l) ~ model + task_id + tier + arm, main, mean)
diffs <- function(x) { z <- merge(x[x$arm == "treatment", ], x[x$arm == "control", ], by = c("task_id", "tier"), suffixes = c(".t", ".c"))
  data.frame(tier = z$tier, ltok = z$ltok.t - z$ltok.c, cor_s = z$cor_s.t - z$cor_s.c, cor_l = z$cor_l.t - z$cor_l.c) }
pooled <- diffs(aggregate(cbind(ltok, cor_s, cor_l) ~ task_id + tier + arm, cell, mean))
units <- list(list(set = "main experiment", model = "pooled over models", z = pooled))
for (m in c(HOSTED, LOCAL)) units[[length(units) + 1]] <- list(set = "main experiment", model = m, z = diffs(cell[cell$model == m, ]))

# ---- contract control: edit-block contract on T1-T3 (new runs) and T4-T6 (main runs) ---
cc <- rd("results/new_arms/cells.csv")
for (m in c(LOCAL, HOSTED)) {
  w <- function(x, a, b) { z <- merge(x[x$cond == a, ], x[x$cond == b, ], by = c("model", "task_id", "tier"), suffixes = c(".t", ".c"))
    data.frame(tier = z$tier, ltok = z$ltok.t - z$ltok.c, cor_s = z$cor_s.t - z$cor_s.c, cor_l = z$cor_l.t - z$cor_l.c) }
  x <- cc[cc$model == m, ]
  z <- rbind(w(x[x$tier %in% c("T1", "T2", "T3"), ], "treatment@editblock_force", "control@editblock_force"),
             w(x[x$tier %in% c("T4", "T5", "T6"), ], "treatment@editblock", "control@editblock"))
  units[[length(units) + 1]] <- list(set = "contract control", model = m, z = z)
}

res <- do.call(rbind, lapply(units, function(u) do.call(rbind, lapply(c("ltok", "cor_s", "cor_l"), function(o)
  data.frame(set = u$set, model = u$model, outcome = c(ltok = "output tokens (log)", cor_s = "correct (strict)", cor_l = "correct (lenient)")[[o]],
             n_tasks = nrow(u$z), t(checks(u$z[[o]], u$z$tier)), stringsAsFactors = FALSE)))))
holm <- function(p) { out <- rep(NA_real_, length(p)); ok <- !is.na(p); out[ok] <- p.adjust(p[ok], "holm"); out }
fam <- ifelse(res$model == "pooled over models", NA, ifelse(res$set == "contract control" & res$model %in% HOSTED, NA, paste(res$set, res$outcome)))
for (k in c("p_F", "p_welch", "p_perm", "p_kw")) {
  res[[paste0(k, "_holm")]] <- NA_real_
  for (f in unique(na.omit(fam))) { ix <- which(fam == f); res[[paste0(k, "_holm")]][ix] <- holm(res[[k]][ix]) }
}

# ---- equivalence with the split-plot and one-way results already reported -------------
sp <- rbind(cbind(scoring = "strict", rd("results/clustered/r1_strict_interaction.csv")),
            cbind(scoring = "lenient", rd("results/clustered/r1_lenient_interaction.csv")))
key <- function(model, outcome) { mm <- ifelse(model == "pooled over models", "POOLED", model)
  sc <- ifelse(outcome == "correct (strict)", "strict", "lenient"); oc <- ifelse(outcome == "output tokens (log)", "ltok", "correct")
  v <- mapply(function(a, b, c) { r <- sp[sp$model == a & sp$scoring == b & sp$outcome == c, "F"]; if (length(r)) r[1] else NA }, mm, sc, oc)
  unname(v) }
mx <- res$set == "main experiment"
res$F_split_plot <- NA; res$F_split_plot[mx] <- key(res$model[mx], res$outcome[mx])
ec <- rd("results/new_arms/ec_anova.csv")
cx <- res$set == "contract control"
res$F_split_plot[cx] <- mapply(function(m, o) { r <- ec[ec$model == m, ]
  switch(o, "output tokens (log)" = r$tok_F, "correct (strict)" = r$cor_s_F, "correct (lenient)" = r$cor_l_F) }, res$model[cx], res$outcome[cx])
mismatch <- which(!is.na(res$F) & !is.na(res$F_split_plot) & abs(res$F - res$F_split_plot) > 1e-6 * pmax(1, abs(res$F)))
write.csv(res, file.path(OUT, "checks.csv"), row.names = FALSE)

# ---- limits of per-tier inference (six tasks per tier): the smallest attainable two-sided
# sign-flip p, its Holm-adjusted value across six tiers, and the per-tier minimum detectable
# effect (power 0.80, alpha 0.05) from the pooled within-tier SD of the task-level differences
n_tier <- 6; p_min <- 2 / 2^n_tier; mult <- (qt(0.975, n_tier - 1) + qt(0.80, n_tier - 1)) / sqrt(n_tier)
lim <- do.call(rbind, lapply(units[-1], function(u) do.call(rbind, lapply(c("ltok", "cor_l"), function(o) {
  if (u$set != "main experiment") return(NULL)
  s2 <- tapply(u$z[[o]], u$z$tier, var); sdw <- sqrt(mean(s2, na.rm = TRUE)); e <- mult * sdw
  data.frame(model = u$model, outcome = c(ltok = "output tokens", cor_l = "correct (lenient)")[[o]], n_per_tier = n_tier,
             p_min_two_sided = p_min, p_min_holm6 = min(1, 6 * p_min), mde_multiplier_sd = mult, sd_within_tier = sdw,
             mde_natural = if (o == "ltok") 100 * (exp(e) - 1) else 100 * e,
             mde_unit = if (o == "ltok") "% tokens" else "points") }))))
write.csv(lim, file.path(OUT, "tier_limits.csv"), row.names = FALSE)

rep_lines <- c(sprintf("Interaction checks (%s), %d permutations per test", format(Sys.time(), "%Y-%m-%d %H:%M"), B),
  sprintf("One-way F on task-level differences equals the reported split-plot / one-way F in every unit: %s (mismatches %d)",
          if (length(mismatch)) "NO" else "yes", length(mismatch)),
  capture.output(print(res[, c("set", "model", "outcome", "F", "p_F", "p_welch", "p_perm", "p_kw", "p_fligner", "p_shapiro", "sd_min", "sd_max")],
                       row.names = FALSE, digits = 3)),
  "", sprintf("Per-tier limits: n = 6 tasks, smallest two-sided sign-flip p %.4f (Holm over six tiers %.3f), MDE = %.2f SD of the task-level differences", p_min, min(1, 6 * p_min), mult),
  capture.output(print(lim[, c("model", "outcome", "sd_within_tier", "mde_natural", "mde_unit")], row.names = FALSE, digits = 3)),
  "", "Holm-adjusted (per set and outcome across models; contract control local only):",
  capture.output(print(res[!is.na(fam), c("set", "model", "outcome", "p_F_holm", "p_welch_holm", "p_perm_holm", "p_kw_holm")], row.names = FALSE, digits = 3)))
writeLines(rep_lines, file.path(OUT, "report.txt")); cat(rep_lines, sep = "\n")
