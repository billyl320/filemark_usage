#!/usr/bin/env Rscript
# analyze_new_arms.R: the pre-registered analysis of the revision's new arms
# (docs/REVISION_EXPERIMENTS.md, Section 6). Unit: the task (replicates averaged within
# model, task, condition). Tests: two-sided sign-flip permutation over task-level
# differences (exact for 18 tasks), Wilcoxon as a check; cluster-bootstrap intervals
# resampling tasks within tier. Same helpers as R/analyze_clustered.R.
#
# Confirmatory (five local models; Holm within each experiment and outcome across the
# local models, all of the experiment's named contrasts in one family; the per-contrast
# family is reported as a check):
#   E-A  A1 treatment vs fb_list (format at fixed wording); A2 fb_list vs control
#        (wording at fixed format): output tokens and correctness.
#   E-B  off5, caller, symptom, each vs treatment: correctness and output tokens.
#   E-C  arm x tier under the edit-block contract across T1-T6: one-way ANOVA of the
#        task-level treatment-minus-control differences across tiers (Kruskal-Wallis
#        as a check), per model.
# Exploratory: the same contrasts for the two Claude models against the July
# references (nominal p-values), with a sensitivity run that drops tool-use runs.
# Descriptive: the 2 x 2 interaction, component arms and misplaced arms vs fb_list,
# ci_export contrasts, and the treatment effect at T4 under full rewrite vs edit blocks.
# Correctness findings must hold under strict AND lenient scoring (claim rule).
#
# References: local control and treatment on T4-T6 from the corrected main design
# (results/results_main_agentic_r1.csv, 13 replicates); Claude references from the July
# main wave (the same rows). The hosted drift-check runs are not used as references.
#
#   Rscript R/analyze_new_arms.R [--boot 10000]
# Writes results/new_arms/{contrasts,ec_anova,descriptive}.csv and report.txt.

args <- commandArgs(trailingOnly = TRUE)
get_opt <- function(flag, default = NULL) { i <- which(args == flag)
  if (length(i) && i < length(args)) args[i + 1L] else default }
B_boot <- as.integer(get_opt("--boot", "10000"))
setwd(normalizePath("."))
set.seed(20261014)
OUT <- "results/new_arms"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
LOCAL <- c("qwen2.5-coder:14b", "qwen3-coder:30b", "llama3.1:latest", "gemma3:27b", "gemma4:26b")
HOSTED <- c("claude-opus", "claude-sonnet")

# ---- data -------------------------------------------------------------------
contract_of <- function(id) ifelse(grepl("__editblock_force", id), "editblock_force",
  ifelse(grepl("__full_force", id), "full_force", ifelse(grepl("__editblock", id), "editblock", "full")))
ref <- rd("results/results_main_agentic_r1.csv")
ref <- ref[ref$arm %in% c("control", "treatment"), ]
lref <- rbind(rd("results/rescore_lenient_main_r1.csv")[, c("run_id", "run_status")])
newl <- rd("results/results_local_r1.csv"); newh <- rd("results/results_claude_r1.csv")
newh <- newh[!(grepl("__editblock__r1$", newh$run_id) & newh$arm %in% c("control", "treatment")), ]  # drop drift check
lnew <- rbind(rd("results/rescore_lenient_local_r1.csv")[, c("run_id", "run_status")],
              rd("results/rescore_lenient_claude_r1.csv")[, c("run_id", "run_status")])
tooluse <- rd("results/tool_use_r1.csv")$run_id
cols <- c("run_id", "model", "task_id", "tier", "arm", "rep", "run_status", "out_tokens")
d <- rbind(cbind(ref[, cols], wave = "reference"), cbind(newl[, cols], wave = "new"), cbind(newh[, cols], wave = "new"))
lall <- rbind(lref, lnew)
i <- match(d$run_id, lall$run_id); if (anyNA(i)) stop("lenient outcome missing for ", sum(is.na(i)), " runs")
d$contract <- contract_of(d$run_id)
d$cond <- paste(d$arm, d$contract, sep = "@")
d$ltok <- log(d$out_tokens + 1)
d$cor_s <- as.numeric(d$run_status == "correct")
d$cor_l <- as.numeric(lall$run_status[i] == "correct")
d$tool <- d$run_id %in% tooluse

# ---- helpers (as in R/analyze_clustered.R) -----------------------------------
signflip_p <- function(x) {
  x <- x[!is.na(x)]; n <- length(x)
  if (n == 0 || all(x == 0)) return(NA_real_)
  obs <- abs(mean(x))
  if (n <= 20) { s <- as.matrix(expand.grid(rep(list(c(-1, 1)), n))); return(mean(abs(s %*% x / n) >= obs - 1e-12)) }
  s <- matrix(sample(c(-1, 1), n * 100000, replace = TRUE), nrow = 100000)
  (sum(abs(s %*% x / n) >= obs - 1e-12) + 1) / 100001
}
wilcox_p <- function(x) { x <- x[!is.na(x)]; if (!length(x) || all(x == 0)) NA_real_ else
  suppressWarnings(wilcox.test(x, exact = FALSE)$p.value) }
boot_ci <- function(x, tier) {
  if (all(x == 0)) return(c(0, 0))
  by_tier <- split(seq_along(x), tier)
  v <- replicate(B_boot, mean(x[unlist(lapply(by_tier, function(ix) ix[sample.int(length(ix), length(ix), TRUE)]))]))
  unname(quantile(v, c(.025, .975)))
}
holm <- function(p) { out <- rep(NA_real_, length(p)); ok <- !is.na(p); out[ok] <- p.adjust(p[ok], "holm"); out }

cells <- function(dd) aggregate(cbind(ltok, cor_s, cor_l, out_tokens) ~ model + task_id + tier + cond, dd, mean)
cl_all <- cells(d); cl_notool <- cells(d[!d$tool, ])
write.csv(cl_all, file.path(OUT, "cells.csv"), row.names = FALSE)   # task-level cell means (figures)

# cluster bootstrap on its own random stream (seed 20261022), added in FileMark round 1 for the
# correctness intervals; it leaves the random stream, and so every earlier output, unchanged
iso_boot <- function(v, tier) {
  if (exists(".Random.seed", envir = globalenv())) { old <- get(".Random.seed", envir = globalenv())
    on.exit(assign(".Random.seed", old, envir = globalenv())) }
  set.seed(20261022); boot_ci(v, tier)
}

# contrast a - b for one model over the tasks both conditions cover
contrast <- function(cl, m, a, b, exp, label) {
  x <- cl[cl$model == m & cl$cond == a, ]; y <- cl[cl$model == m & cl$cond == b, ]
  z <- merge(x, y, by = c("model", "task_id", "tier"), suffixes = c(".a", ".b"))
  dl <- z$ltok.a - z$ltok.b; ds <- z$cor_s.a - z$cor_s.b; dlen <- z$cor_l.a - z$cor_l.b
  ci <- boot_ci(dl, z$tier)
  data.frame(experiment = exp, contrast = label, model = m, a = a, b = b, n_tasks = nrow(z),
    tok_change = exp(mean(dl)) - 1, tok_ci_lo = exp(ci[1]) - 1, tok_ci_hi = exp(ci[2]) - 1,
    tok_ratio_of_means = sum(z$out_tokens.a) / sum(z$out_tokens.b) - 1,
    tok_fewer = sum(dl < 0), tok_more = sum(dl > 0), tok_p = signflip_p(dl), tok_p_wilcox = wilcox_p(dl),
    cor_s_a = mean(z$cor_s.a), cor_s_b = mean(z$cor_s.b), cor_s_diff = mean(ds), cor_s_up = sum(ds > 0), cor_s_down = sum(ds < 0),
    cor_s_p = signflip_p(ds), cor_s_p_wilcox = wilcox_p(ds),
    cor_l_a = mean(z$cor_l.a), cor_l_b = mean(z$cor_l.b), cor_l_diff = mean(dlen), cor_l_up = sum(dlen > 0), cor_l_down = sum(dlen < 0),
    cor_l_p = signflip_p(dlen), cor_l_p_wilcox = wilcox_p(dlen),
    cor_s_ci_lo = iso_boot(ds, z$tier)[1], cor_s_ci_hi = iso_boot(ds, z$tier)[2],
    cor_l_ci_lo = iso_boot(dlen, z$tier)[1], cor_l_ci_hi = iso_boot(dlen, z$tier)[2], stringsAsFactors = FALSE)
}
E <- "editblock"
spec <- list(
  list("E-A", "A1 format at fixed wording", paste0("treatment@", E), paste0("fb_list@", E)),
  list("E-A", "A2 wording at fixed format", paste0("fb_list@", E), paste0("control@", E)),
  list("E-B", "off5 vs accurate", paste0("off5@", E), paste0("treatment@", E)),
  list("E-B", "caller vs accurate", paste0("caller@", E), paste0("treatment@", E)),
  list("E-B", "symptom vs accurate", paste0("symptom@", E), paste0("treatment@", E)))
run_spec <- function(cl, models) do.call(rbind, lapply(spec, function(s) do.call(rbind, lapply(models, function(m) contrast(cl, m, s[[3]], s[[4]], s[[1]], s[[2]])))))
conf <- run_spec(cl_all, LOCAL); conf$scope <- "confirmatory"
expl <- run_spec(cl_all, HOSTED); expl$scope <- "exploratory"
expl_nt <- run_spec(cl_notool, HOSTED); expl_nt$scope <- "exploratory, tool-use runs excluded"
for (o in c("tok_p", "cor_s_p", "cor_l_p")) {
  conf[[paste0(o, "_holm")]] <- ave(conf[[o]], conf$experiment, FUN = holm)                    # experiment family
  conf[[paste0(o, "_holm_percontrast")]] <- ave(conf[[o]], conf$contrast, FUN = holm)         # check
  expl[[paste0(o, "_holm")]] <- NA; expl[[paste0(o, "_holm_percontrast")]] <- NA
  expl_nt[[paste0(o, "_holm")]] <- NA; expl_nt[[paste0(o, "_holm_percontrast")]] <- NA
}
con <- rbind(conf, expl, expl_nt)
write.csv(con, file.path(OUT, "contrasts.csv"), row.names = FALSE)

# ---- E-C: arm x tier under the edit-block contract, T1-T6 -------------------
ec <- do.call(rbind, lapply(c(LOCAL, HOSTED), function(m) {
  small <- cl_all[cl_all$model == m & cl_all$tier %in% c("T1", "T2", "T3"), ]
  large <- cl_all[cl_all$model == m & cl_all$tier %in% c("T4", "T5", "T6"), ]
  w <- function(x, a, b) { z <- merge(x[x$cond == a, ], x[x$cond == b, ], by = c("model", "task_id", "tier"), suffixes = c(".t", ".c"))
    data.frame(tier = z$tier, dl = z$ltok.t - z$ltok.c, ds = z$cor_s.t - z$cor_s.c, dlen = z$cor_l.t - z$cor_l.c) }
  z <- rbind(w(small, "treatment@editblock_force", "control@editblock_force"), w(large, "treatment@editblock", "control@editblock"))
  z$tier <- factor(z$tier)
  an <- function(v) { if (length(unique(z[[v]])) < 2) return(c(F = NA, p = NA, kw = NA))
    a <- summary(aov(z[[v]] ~ z$tier))[[1]]; c(F = a[1, "F value"], p = a[1, "Pr(>F)"], kw = kruskal.test(z[[v]] ~ z$tier)$p.value) }
  tm <- function(v) paste(sprintf("%s %+.3f", levels(z$tier), tapply(z[[v]], z$tier, mean)), collapse = "; ")
  a1 <- an("dl"); a2 <- an("ds"); a3 <- an("dlen")
  data.frame(model = m, scope = if (m %in% LOCAL) "confirmatory" else "exploratory", n_tasks = nrow(z),
    tok_F = a1[["F"]], tok_p = a1[["p"]], tok_kw = a1[["kw"]], tok_by_tier = tm("dl"),
    cor_s_F = a2[["F"]], cor_s_p = a2[["p"]], cor_s_kw = a2[["kw"]], cor_s_by_tier = tm("ds"),
    cor_l_F = a3[["F"]], cor_l_p = a3[["p"]], cor_l_kw = a3[["kw"]], cor_l_by_tier = tm("dlen"), stringsAsFactors = FALSE)
}))
for (o in c("tok_p", "cor_s_p", "cor_l_p")) ec[[paste0(o, "_holm")]] <- ifelse(ec$scope == "confirmatory", ave(ec[[o]], ec$scope, FUN = holm), NA)
write.csv(ec, file.path(OUT, "ec_anova.csv"), row.names = FALSE)

# ---- descriptive ---------------------------------------------------------------
dspec <- list(
  list("E-A", "ci_export vs control (format at control wording)", paste0("ci_export@", E), paste0("control@", E)),
  list("E-A", "treatment vs ci_export (wording at export format)", paste0("treatment@", E), paste0("ci_export@", E)),
  list("E-A", "fb_lines vs fb_list (line numbers only)", paste0("fb_lines@", E), paste0("fb_list@", E)),
  list("E-A", "fb_quote vs fb_list (quoted span only)", paste0("fb_quote@", E), paste0("fb_list@", E)),
  list("E-B", "off5 vs fb_list", paste0("off5@", E), paste0("fb_list@", E)),
  list("E-B", "caller vs fb_list", paste0("caller@", E), paste0("fb_list@", E)),
  list("E-B", "symptom vs fb_list", paste0("symptom@", E), paste0("fb_list@", E)),
  list("E-C", "T4 treatment vs control under full rewrite", "treatment@full_force", "control@full_force"),
  list("E-C", "T4 treatment vs control under edit blocks", paste0("treatment@", E), paste0("control@", E)))
desc <- do.call(rbind, lapply(dspec, function(s) do.call(rbind, lapply(c(LOCAL, HOSTED), function(m) {
  cl <- if (s[[1]] == "E-C") cl_all[cl_all$tier == "T4", ] else cl_all
  contrast(cl, m, s[[3]], s[[4]], s[[1]], s[[2]]) }))))
# 2 x 2 wording x format interaction on task means: (treatment - ci_export) - (fb_list - control)
inter <- do.call(rbind, lapply(c(LOCAL, HOSTED), function(m) {
  g <- function(cn, v) { x <- cl_all[cl_all$model == m & cl_all$cond == paste0(cn, "@", E), ]; setNames(x[[v]], x$task_id) }
  r <- lapply(c("ltok", "cor_s", "cor_l"), function(v) { t <- g("treatment", v); ce <- g("ci_export", v); fl <- g("fb_list", v); co <- g("control", v)
    k <- Reduce(intersect, list(names(t), names(ce), names(fl), names(co))); x <- (t[k] - ce[k]) - (fl[k] - co[k]); c(mean(x), signflip_p(x)) })
  data.frame(model = m, tok_interaction = r[[1]][1], tok_p = r[[1]][2], cor_s_interaction = r[[2]][1], cor_s_p = r[[2]][2],
             cor_l_interaction = r[[3]][1], cor_l_p = r[[3]][2]) }))
write.csv(desc, file.path(OUT, "descriptive.csv"), row.names = FALSE)
write.csv(inter, file.path(OUT, "interaction_2x2.csv"), row.names = FALSE)

# ---- report -------------------------------------------------------------------
f3 <- function(p) ifelse(is.na(p), "   NA", formatC(p, format = "g", digits = 2))
rep_lines <- c(sprintf("New-arm analysis (%s): %d reference and %d new runs; boot %d", format(Sys.time(), "%Y-%m-%d %H:%M"),
                       sum(d$wave == "reference"), sum(d$wave == "new"), B_boot), "")
row_line <- function(x, holmcol = TRUE) sprintf(
  "  %-18s tok %+6.1f%% [%+.1f, %+.1f] %2d/%2d p %s%s | cor strict %.3f->%.3f (%+.3f) %d/%d p %s%s | lenient %+.3f p %s%s",
  x$model, 100 * x$tok_change, 100 * x$tok_ci_lo, 100 * x$tok_ci_hi, x$tok_fewer, x$tok_more, f3(x$tok_p),
  if (holmcol) paste0(" pH ", f3(x$tok_p_holm)) else "", x$cor_s_b, x$cor_s_a, x$cor_s_diff, x$cor_s_up, x$cor_s_down, f3(x$cor_s_p),
  if (holmcol) paste0(" pH ", f3(x$cor_s_p_holm)) else "", x$cor_l_diff, f3(x$cor_l_p), if (holmcol) paste0(" pH ", f3(x$cor_l_p_holm)) else "")
for (s in spec) {
  rep_lines <- c(rep_lines, sprintf("%s %s (%s minus %s), confirmatory, Holm across the experiment's local contrasts:", s[[1]], s[[2]], s[[3]], s[[4]]))
  x <- conf[conf$contrast == s[[2]], ]; for (k in seq_len(nrow(x))) rep_lines <- c(rep_lines, row_line(x[k, ]))
  x <- expl[expl$contrast == s[[2]], ]; for (k in seq_len(nrow(x))) rep_lines <- c(rep_lines, paste(row_line(x[k, ], FALSE), "[exploratory]"))
  rep_lines <- c(rep_lines, "")
}
rep_lines <- c(rep_lines, "E-C arm x tier under the edit-block contract (one-way ANOVA of task-level differences across T1-T6):")
for (k in seq_len(nrow(ec))) rep_lines <- c(rep_lines, with(ec[k, ], sprintf("  %-18s %-12s tok F %.2f p %s pH %s (KW %s) | cor strict F %.2f p %s pH %s | lenient p %s pH %s",
  model, scope, tok_F, f3(tok_p), f3(tok_p_holm), f3(tok_kw), cor_s_F, f3(cor_s_p), f3(cor_s_p_holm), f3(cor_l_p), f3(cor_l_p_holm))))
writeLines(rep_lines, file.path(OUT, "report.txt")); cat(rep_lines, sep = "\n")
