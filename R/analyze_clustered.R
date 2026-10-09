#!/usr/bin/env Rscript
# analyze_clustered.R: task-level (cluster-aware) inference for revision R1
# (docs/REVISION_R1.md Section 4; referee comment R1.1). The unit of inference is the
# task: the replicates of each (model, task, arm) cell are averaged first, and every
# test compares arms across tasks. The original run-level tests are recomputed as a
# secondary analysis, labeled conditional on these 36 tasks.
#
#   Rscript R/analyze_clustered.R --csv results/results_main_agentic.csv --tag original_strict
#   Rscript R/analyze_clustered.R --csv results/results_main_agentic.csv \
#     --lenient results/rescore_lenient_main.csv --tag original_lenient
#
# Writes results/clustered/<tag>_*.csv and <tag>_report.txt. Base R plus lme4.

args <- commandArgs(trailingOnly = TRUE)
get_opt <- function(flag, default = NULL) {
  i <- which(args == flag); if (length(i) && i < length(args)) args[i + 1L] else default
}
in_csv  <- get_opt("--csv", "results/results_main_agentic.csv")
len_csv <- get_opt("--lenient")
tag     <- get_opt("--tag", "original_strict")
B_boot  <- as.integer(get_opt("--boot", "10000"))
B_flip  <- as.integer(get_opt("--flips", "100000"))
setwd(normalizePath("."))
OUT <- "results/clustered"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
set.seed(20261009)

d <- read.csv(in_csv, stringsAsFactors = FALSE)
if (!is.null(len_csv)) {                     # lenient scoring replaces status and score
  l <- read.csv(len_csv, stringsAsFactors = FALSE)
  i <- match(d$run_id, l$run_id)
  if (anyNA(i)) stop("lenient file does not cover every run")
  d$run_status <- l$run_status[i]; d$score <- as.numeric(l$score[i])
}
d$correct <- as.integer(d$run_status == "correct")
d$ltok <- log(d$out_tokens + 1)
d$tgroup <- ifelse(d$tier %in% c("T1", "T2", "T3"), "T1-T3", "T4-T6")
models <- unique(d$model)
report <- character(0)
say <- function(...) { s <- sprintf(...); report <<- c(report, s); cat(s, "\n") }
say("analyze_clustered: %s (%s), %d runs, %d models, %d tasks", tag, in_csv, nrow(d), length(models),
    length(unique(d$task_id)))

# ---- task-level cell means --------------------------------------------------
cell <- aggregate(cbind(out_tokens, ltok, correct, score) ~ model + task_id + tier + tgroup + arm,
                  data = d, FUN = mean, na.action = na.omit)
wide <- function(x) {
  c0 <- x[x$arm == "control", ]; t1 <- x[x$arm == "treatment", ]
  merge(c0, t1, by = c("model", "task_id", "tier", "tgroup"), suffixes = c(".c", ".t"))
}
tw <- wide(cell)

signflip_p <- function(x) {
  x <- x[!is.na(x)]; n <- length(x)
  if (n == 0 || all(x == 0)) return(NA_real_)
  obs <- abs(mean(x))
  if (n <= 20) {
    s <- as.matrix(expand.grid(rep(list(c(-1, 1)), n)))
    return(mean(abs(s %*% x / n) >= obs - 1e-12))
  }
  s <- matrix(sample(c(-1, 1), n * B_flip, replace = TRUE), nrow = B_flip)
  (sum(abs(s %*% x / n) >= obs - 1e-12) + 1) / (B_flip + 1)
}
wilcox_p <- function(x) { x <- x[!is.na(x)]; if (!length(x) || all(x == 0)) NA_real_ else
  suppressWarnings(wilcox.test(x, exact = FALSE)$p.value) }

# cluster bootstrap: resample tasks within tier; returns a percentile 95% CI of stat()
boot_ci <- function(x, stat) {
  by_tier <- split(seq_len(nrow(x)), x$tier)
  v <- replicate(B_boot, stat(x[unlist(lapply(by_tier, function(ix) ix[sample.int(length(ix), length(ix), TRUE)])), ]))
  unname(quantile(v, c(.025, .975), na.rm = TRUE))
}
ratio_change <- function(x) sum(x$out_tokens.t) / sum(x$out_tokens.c) - 1

contrast_rows <- function(x, label) {
  dl <- x$ltok.t - x$ltok.c; dc <- x$correct.t - x$correct.c; ds <- x$score.t - x$score.c
  ci_r <- if (nrow(x) >= 18) boot_ci(x, ratio_change) else c(NA, NA)
  ci_c <- if (nrow(x) >= 18) boot_ci(x, function(z) mean(z$correct.t - z$correct.c)) else c(NA, NA)
  data.frame(set = label, n_tasks = nrow(x),
    tok_change = ratio_change(x), tok_ci_lo = ci_r[1], tok_ci_hi = ci_r[2],
    tok_geo_change = exp(mean(dl)) - 1, tok_tasks_fewer = sum(dl < 0), tok_tasks_more = sum(dl > 0),
    tok_p_signflip = signflip_p(dl), tok_p_wilcox = wilcox_p(dl),
    cor_ctrl = mean(x$correct.c), cor_treat = mean(x$correct.t), cor_diff = mean(dc),
    cor_ci_lo = ci_c[1], cor_ci_hi = ci_c[2], cor_tasks_up = sum(dc > 0), cor_tasks_down = sum(dc < 0),
    cor_p_signflip = signflip_p(dc), cor_p_wilcox = wilcox_p(dc),
    score_diff = mean(ds), score_p_signflip = signflip_p(ds), score_p_wilcox = wilcox_p(ds),
    stringsAsFactors = FALSE)
}
holm <- function(tab, cols) { for (k in cols) tab[[paste0(k, "_holm")]] <- p.adjust(tab[[k]], "holm"); tab }

# ---- per model (36 tasks), then per tier group (18 tasks) -------------------
per_model <- do.call(rbind, lapply(models, function(m) cbind(model = m, contrast_rows(tw[tw$model == m, ], "all tasks"))))
per_model <- holm(per_model, c("tok_p_signflip", "cor_p_signflip", "score_p_signflip"))
write.csv(per_model, file.path(OUT, paste0(tag, "_models.csv")), row.names = FALSE)

per_group <- do.call(rbind, lapply(models, function(m) do.call(rbind, lapply(c("T1-T3", "T4-T6"), function(g)
  cbind(model = m, contrast_rows(tw[tw$model == m & tw$tgroup == g, ], g))))))
per_group <- do.call(rbind, lapply(split(per_group, per_group$set), holm,
                                   cols = c("tok_p_signflip", "cor_p_signflip", "score_p_signflip")))
write.csv(per_group, file.path(OUT, paste0(tag, "_groups.csv")), row.names = FALSE)

# per tier: descriptive only (six tasks per tier)
per_tier <- do.call(rbind, lapply(split(tw, list(tw$model, tw$tier), drop = TRUE), function(x)
  data.frame(model = x$model[1], tier = x$tier[1], n_tasks = nrow(x), tok_change = ratio_change(x),
             cor_diff = mean(x$correct.t - x$correct.c), score_diff = mean(x$score.t - x$score.c))))
write.csv(per_tier[order(per_tier$model, per_tier$tier), ], file.path(OUT, paste0(tag, "_tiers.csv")), row.names = FALSE)

# pooled over models: one task-level difference per task (mean over models)
pool <- aggregate(cbind(correct.c, correct.t, score.c, score.t) ~ task_id + tier + tgroup, data = tw, FUN = mean)
pc <- pool$correct.t - pool$correct.c; ps <- pool$score.t - pool$score.c
pooled <- data.frame(set = c("all", "T1-T3", "T4-T6"),
  n_tasks = c(nrow(pool), sum(pool$tgroup == "T1-T3"), sum(pool$tgroup == "T4-T6")),
  cor_diff = c(mean(pc), mean(pc[pool$tgroup == "T1-T3"]), mean(pc[pool$tgroup == "T4-T6"])),
  cor_p_signflip = c(signflip_p(pc), signflip_p(pc[pool$tgroup == "T1-T3"]), signflip_p(pc[pool$tgroup == "T4-T6"])),
  score_diff = c(mean(ps), mean(ps[pool$tgroup == "T1-T3"]), mean(ps[pool$tgroup == "T4-T6"])),
  score_p_signflip = c(signflip_p(ps), signflip_p(ps[pool$tgroup == "T1-T3"]), signflip_p(ps[pool$tgroup == "T4-T6"])))
write.csv(pooled, file.path(OUT, paste0(tag, "_pooled.csv")), row.names = FALSE)

# ---- arm x tier: split-plot ANOVA on task-level cell means ------------------
inter <- do.call(rbind, lapply(c(models, "POOLED"), function(m) {
  x <- if (m == "POOLED") aggregate(cbind(ltok, correct, score) ~ task_id + tier + arm, data = cell, FUN = mean)
       else cell[cell$model == m, ]
  x$tier <- factor(x$tier); x$arm <- factor(x$arm); x$task_id <- factor(x$task_id)
  do.call(rbind, lapply(c("ltok", "correct", "score"), function(v) {
    one <- function(y) {
      x$y <- y
      if (var(x$y) == 0) return(c(NA, NA, NA, NA))
      s <- summary(aov(y ~ arm * tier + Error(task_id / arm), data = x))
      w <- s[["Error: task_id:arm"]][[1]]; r <- grep("arm:tier", rownames(w))
      if (!length(r)) return(c(NA, NA, NA, NA))
      c(w[r, "Df"], w[nrow(w), "Df"], w[r, "F value"], w[r, "Pr(>F)"])
    }
    a <- one(x[[v]]); rk <- one(rank(x[[v]]))
    data.frame(model = m, outcome = v, df1 = a[1], df2 = a[2], F = a[3], p = a[4], F_rank = rk[3], p_rank = rk[4])
  }))
}))
write.csv(inter, file.path(OUT, paste0(tag, "_interaction.csv")), row.names = FALSE)

# ---- ICC of paired differences and design effect ----------------------------
key <- c("model", "task_id", "rep")
pr <- merge(d[d$arm == "control", c(key, "ltok", "correct")], d[d$arm == "treatment", c(key, "ltok", "correct")],
            by = key, suffixes = c(".c", ".t"))
icc1 <- function(y, g) { ok <- !is.na(y); y <- y[ok]; g <- factor(g[ok]); if (var(y) == 0) return(NA)
  k <- mean(table(g)); a <- anova(lm(y ~ g)); (a[1, 3] - a[2, 3]) / (a[1, 3] + (k - 1) * a[2, 3]) }
icc <- do.call(rbind, lapply(models, function(m) { x <- pr[pr$model == m, ]; k <- mean(table(x$task_id))
  i1 <- icc1(x$ltok.t - x$ltok.c, x$task_id); i2 <- icc1(x$correct.t - x$correct.c, x$task_id)
  data.frame(model = m, reps_per_task = k, icc_tokens = i1, deff_tokens = 1 + (k - 1) * i1,
             icc_correct = i2, deff_correct = 1 + (k - 1) * i2, pairs = nrow(x),
             eff_pairs_tokens = nrow(x) / (1 + (k - 1) * i1)) }))
write.csv(icc, file.path(OUT, paste0(tag, "_icc.csv")), row.names = FALSE)

# ---- model-based check (lme4) -----------------------------------------------
mm <- NULL
if (suppressWarnings(requireNamespace("lme4", quietly = TRUE))) {
  mm <- do.call(rbind, lapply(models, function(m) {
    x <- d[d$model == m & !is.na(d$ltok), ]; x$trt <- as.integer(x$arm == "treatment")
    f1 <- tryCatch(lme4::lmer(ltok ~ trt + (1 + trt | task_id), data = x, REML = FALSE), error = function(e) NULL)
    r1 <- if (is.null(f1)) c(NA, NA, NA) else { co <- summary(f1)$coefficients["trt", ]
      c(co[1], co[2], 2 * pnorm(-abs(co[1] / co[2]))) }
    ceiling_or_floor <- mean(x$correct) %in% c(0, 1)
    f2 <- if (ceiling_or_floor) NULL else tryCatch(suppressWarnings(lme4::glmer(correct ~ trt + (1 + trt | task_id),
            data = x, family = binomial)), error = function(e) NULL)
    r2 <- if (is.null(f2)) c(NA, NA, NA) else { co <- summary(f2)$coefficients["trt", ]; c(co[1], co[2], co[4]) }
    data.frame(model = m, tok_log_effect = r1[1], tok_se = r1[2], tok_p = r1[3],
               tok_singular = if (is.null(f1)) NA else lme4::isSingular(f1),
               cor_logit_effect = r2[1], cor_se = r2[2], cor_p = r2[3],
               cor_note = if (ceiling_or_floor) "ceiling or floor: not fitted" else if (is.null(f2)) "fit failed" else
                 if (lme4::isSingular(f2)) "singular fit" else "")
  }))
  write.csv(mm, file.path(OUT, paste0(tag, "_lme4.csv")), row.names = FALSE)
}

# ---- secondary: the original run-level tests (conditional on these 36 tasks) ---
run_level <- do.call(rbind, lapply(models, function(m) {
  x <- pr[pr$model == m, ]; b <- sum(x$correct.t == 1 & x$correct.c == 0); c <- sum(x$correct.t == 0 & x$correct.c == 1)
  data.frame(model = m, pairs = nrow(x),
             tok_p_wilcox_runlevel = suppressWarnings(wilcox.test(x$ltok.t, x$ltok.c, paired = TRUE)$p.value),
             b = b, c = c, mcnemar_p = if (b + c > 0) mcnemar.test(matrix(c(0, c, b, 0), 2))$p.value else NA)
}))
write.csv(run_level, file.path(OUT, paste0(tag, "_runlevel.csv")), row.names = FALSE)

# ---- report -----------------------------------------------------------------
f3 <- function(p) ifelse(is.na(p), "   NA", formatC(p, format = "g", digits = 2))
say("\nPer model, task level (n = %d): tokens (ratio of means, 95%% cluster-bootstrap CI), correctness", length(unique(d$task_id)))
for (i in seq_len(nrow(per_model))) with(per_model[i, ], say(
  "  %-18s tok %+6.1f%% [%+.1f, %+.1f] fewer/more %2d/%2d p_flip %s p_H %s | cor %.3f->%.3f (%+.3f) up/down %d/%d p_flip %s p_H %s",
  model, 100 * tok_change, 100 * tok_ci_lo, 100 * tok_ci_hi, tok_tasks_fewer, tok_tasks_more, f3(tok_p_signflip),
  f3(tok_p_signflip_holm), cor_ctrl, cor_treat, cor_diff, cor_tasks_up, cor_tasks_down, f3(cor_p_signflip),
  f3(cor_p_signflip_holm)))
say("\nPooled over models (task level): correctness %+.3f (p_flip %s, %d tasks); T4-T6 %+.3f (p_flip %s)",
    pooled$cor_diff[1], f3(pooled$cor_p_signflip[1]), pooled$n_tasks[1], pooled$cor_diff[3], f3(pooled$cor_p_signflip[3]))
pi <- inter[inter$model == "POOLED", ]
say("Arm x tier, split-plot on task means (pooled over models): %s",
    paste(sprintf("%s F(%g,%g) = %.2f p = %s (rank p = %s)", pi$outcome, pi$df1, pi$df2, pi$F, f3(pi$p), f3(pi$p_rank)), collapse = "; "))
say("Design effects (tokens): %s", paste(sprintf("%s %.1f", icc$model, icc$deff_tokens), collapse = ", "))
writeLines(report, file.path(OUT, paste0(tag, "_report.txt")))
