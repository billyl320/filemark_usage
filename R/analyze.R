#!/usr/bin/env Rscript
# analyze.R — primary + secondary analyses (base R stats). Writes tidy-free,
# plain CSV tables under results/ for the paper.

setwd(normalizePath("."))
source("R/json_min.R"); source("R/config.R"); source("R/analysis_common.R")

args <- commandArgs(trailingOnly = TRUE)
results_path <- if (length(args) >= 1) args[1] else NULL

d  <- load_results(results_path)
pr <- make_pairs(d)
models <- levels(droplevels(d$model))

`%or%` <- function(a, b) if (length(a) == 0 || is.na(a)) b else a

# ---------------------------------------------------------------------------
# 1. Correctness: per-model paired McNemar + risk difference
# ---------------------------------------------------------------------------
corr_rows <- lapply(c(models, "POOLED"), function(mm) {
  sub <- if (mm == "POOLED") pr else pr[pr$model == mm, ]
  n <- nrow(sub)
  pc <- mean(sub$correct_c); pt <- mean(sub$correct_t)
  b <- sum(sub$correct_c == 0 & sub$correct_t == 1)   # control wrong, treat right
  c_ <- sum(sub$correct_c == 1 & sub$correct_t == 0)   # control right, treat wrong
  mc <- tryCatch(mcnemar.test(matrix(c(
          sum(sub$correct_c == 1 & sub$correct_t == 1), c_,
          b, sum(sub$correct_c == 0 & sub$correct_t == 0)), 2, 2))$p.value,
        error = function(e) NA)
  data.frame(model = mm, n_pairs = n,
             correct_control = round(pc, 4), correct_treatment = round(pt, 4),
             risk_diff = round(pt - pc, 4), discordant_b = b, discordant_c = c_,
             mcnemar_p = signif(mc, 4))
})
corr <- do.call(rbind, corr_rows)
# Holm correction over the per-model family (exclude the pooled row)
fam <- corr$model != "POOLED"
corr$mcnemar_p_holm <- NA
corr$mcnemar_p_holm[fam] <- signif(p.adjust(corr$mcnemar_p[fam], method = "holm"), 4)
write.csv(corr, "results/stats_correctness.csv", row.names = FALSE)

# ---------------------------------------------------------------------------
# 2. Run-status breakdown by model x arm (error / runs_fail / correct)
# ---------------------------------------------------------------------------
rs <- aggregate(cbind(n = rep(1, nrow(d))) ~ model + arm + run_status, data = d, FUN = sum)
tab <- with(d, table(model, arm, run_status))
rs_rows <- list()
for (mm in models) for (aa in c("control", "treatment")) {
  cnt <- tab[mm, aa, ]
  tot <- sum(cnt)
  rs_rows[[length(rs_rows) + 1L]] <- data.frame(
    model = mm, arm = aa, n = tot,
    error     = round((cnt["error"]     %or% 0) / tot, 4),
    runs_fail = round((cnt["runs_fail"] %or% 0) / tot, 4),
    correct   = round((cnt["correct"]   %or% 0) / tot, 4))
}
write.csv(do.call(rbind, rs_rows), "results/stats_runstatus.csv", row.names = FALSE)

# ---------------------------------------------------------------------------
# 3. Token usage: per-model paired difference (Wilcoxon + t), smaller=better
# ---------------------------------------------------------------------------
tok_rows <- lapply(c(models, "POOLED"), function(mm) {
  sub <- if (mm == "POOLED") pr else pr[pr$model == mm, ]
  ok <- is.finite(sub$tokens_c) & is.finite(sub$tokens_t)
  sub <- sub[ok, ]
  diff <- sub$tokens_t - sub$tokens_c
  wp <- tryCatch(wilcox.test(sub$tokens_t, sub$tokens_c, paired = TRUE)$p.value, error = function(e) NA)
  tp <- tryCatch(t.test(sub$tokens_t, sub$tokens_c, paired = TRUE)$p.value, error = function(e) NA)
  data.frame(model = mm, n_pairs = nrow(sub),
             median_tokens_control = round(median(sub$tokens_c), 1),
             median_tokens_treatment = round(median(sub$tokens_t), 1),
             mean_diff = round(mean(diff), 1),
             wilcoxon_p = signif(wp, 4), ttest_p = signif(tp, 4))
})
write.csv(do.call(rbind, tok_rows), "results/stats_tokens.csv", row.names = FALSE)

# ---------------------------------------------------------------------------
# 3b. Partial-credit score: per-model and per-tier paired effects (primary)
# ---------------------------------------------------------------------------
score_rows <- lapply(c(models, "POOLED"), function(mm) {
  sub <- if (mm == "POOLED") pr else pr[pr$model == mm, ]
  diff <- sub$score_t - sub$score_c
  tp <- tryCatch(t.test(sub$score_t, sub$score_c, paired = TRUE)$p.value, error = function(e) NA)
  data.frame(model = mm, n_pairs = nrow(sub),
             score_control = round(mean(sub$score_c), 4),
             score_treatment = round(mean(sub$score_t), 4),
             score_diff = round(mean(diff), 4), ttest_p = signif(tp, 4))
})
write.csv(do.call(rbind, score_rows), "results/stats_score_by_model.csv", row.names = FALSE)

if (!is.null(pr$tier) && any(!is.na(pr$tier))) {
  tiers <- sort(unique(as.character(pr$tier)))
  tier_rows <- lapply(tiers, function(tt) {
    sub <- pr[as.character(pr$tier) == tt, ]
    diff <- sub$score_t - sub$score_c
    # nonparametric primary (reviewer feedback); paired t kept as sensitivity
    wp <- tryCatch(wilcox.test(sub$score_t, sub$score_c, paired = TRUE)$p.value, error = function(e) NA)
    tp <- tryCatch(t.test(sub$score_t, sub$score_c, paired = TRUE)$p.value, error = function(e) NA)
    data.frame(tier = tt, n_pairs = nrow(sub),
               score_control = round(mean(sub$score_c), 4),
               score_treatment = round(mean(sub$score_t), 4),
               score_diff = round(mean(diff), 4),
               median_tokens_control = round(median(sub$tokens_c, na.rm = TRUE), 0),
               median_tokens_treatment = round(median(sub$tokens_t, na.rm = TRUE), 0),
               wilcoxon_p = signif(wp, 4), ttest_p_sensitivity = signif(tp, 4))
  })
  tiertab <- do.call(rbind, tier_rows)
  tiertab$wilcoxon_p_holm <- signif(p.adjust(tiertab$wilcoxon_p, method = "holm"), 4)
  write.csv(tiertab, "results/stats_score_by_tier.csv", row.names = FALSE)
}

# ---------------------------------------------------------------------------
# 3c. OUTPUT-token efficiency (generation tokens; cache-immune, the clean
#     cross-provider efficiency metric). Paired by model / tier / model x tier.
# ---------------------------------------------------------------------------
oc <- d[d$arm == "control",   c("model", "task_id", "tier", "rep", "out_tokens")]
ot <- d[d$arm == "treatment", c("model", "task_id", "tier", "rep", "out_tokens")]
mo <- merge(oc, ot, by = c("model", "task_id", "tier", "rep"), suffixes = c(".c", ".t"))
mo <- mo[is.finite(mo$out_tokens.c) & is.finite(mo$out_tokens.t) & mo$out_tokens.c > 0, ]

ot_model <- do.call(rbind, lapply(sort(unique(as.character(mo$model))), function(mm) {
  s <- mo[mo$model == mm, ]
  wp <- tryCatch(wilcox.test(s$out_tokens.t, s$out_tokens.c, paired = TRUE)$p.value,
                 error = function(e) NA)
  data.frame(model = mm, n_pairs = nrow(s),
             mean_out_control = round(mean(s$out_tokens.c), 1),
             mean_out_treatment = round(mean(s$out_tokens.t), 1),
             pct_change = round(100 * (mean(s$out_tokens.t) / mean(s$out_tokens.c) - 1), 1),
             wilcoxon_p = signif(wp, 4))
}))
ot_model$wilcoxon_p_holm <- signif(p.adjust(ot_model$wilcoxon_p, method = "holm"), 4)
write.csv(ot_model, "results/stats_outtokens_by_model.csv", row.names = FALSE)

if (!is.null(mo$tier) && any(!is.na(mo$tier))) {
  ot_tier <- do.call(rbind, lapply(sort(unique(as.character(mo$tier))), function(tt) {
    s <- mo[as.character(mo$tier) == tt, ]
    data.frame(tier = tt, n_pairs = nrow(s),
               mean_out_control = round(mean(s$out_tokens.c), 1),
               mean_out_treatment = round(mean(s$out_tokens.t), 1),
               pct_change = round(100 * (mean(s$out_tokens.t) / mean(s$out_tokens.c) - 1), 1))
  }))
  write.csv(ot_tier, "results/stats_outtokens_by_tier.csv", row.names = FALSE)

  cells <- unique(mo[, c("model", "tier")])
  ot_cell <- do.call(rbind, lapply(seq_len(nrow(cells)), function(i) {
    s <- mo[mo$model == cells$model[i] & as.character(mo$tier) == as.character(cells$tier[i]), ]
    data.frame(model = cells$model[i], tier = as.character(cells$tier[i]), n_pairs = nrow(s),
               pct_change = round(100 * (mean(s$out_tokens.t) / mean(s$out_tokens.c) - 1), 1))
  }))
  ot_cell <- ot_cell[order(ot_cell$model, ot_cell$tier), ]
  write.csv(ot_cell, "results/stats_outtokens_model_by_tier.csv", row.names = FALSE)
}

# ---------------------------------------------------------------------------
# 4. Constraint adherence rate by model x arm
# ---------------------------------------------------------------------------
con_rows <- list()
for (mm in models) for (aa in c("control", "treatment")) {
  sub <- d[d$model == mm & d$arm == aa, ]
  con_rows[[length(con_rows) + 1L]] <- data.frame(
    model = mm, arm = aa, n = nrow(sub),
    constraint_ok_rate = round(mean(sub$constraint_ok, na.rm = TRUE), 4))
}
write.csv(do.call(rbind, con_rows), "results/stats_constraints.csv", row.names = FALSE)

# ---------------------------------------------------------------------------
# 5. Pooled models: logistic (correct ~ arm*model) and lm (tokens ~ arm*model)
# ---------------------------------------------------------------------------
sink("results/stats_models.txt")
cat("=== lm(score ~ arm * model) ===\n")
ls1 <- tryCatch(lm(score ~ arm * model, data = d), error = function(e) e)
if (inherits(ls1, "lm")) print(summary(ls1)$coefficients) else cat("failed:", conditionMessage(ls1), "\n")
if (!is.null(d$tier)) {
  cat("\n=== lm(score ~ arm * tier)  [headline interaction] ===\n")
  ls2 <- tryCatch(lm(score ~ arm * tier, data = d), error = function(e) e)
  if (inherits(ls2, "lm")) print(summary(ls2)$coefficients) else cat("failed:", conditionMessage(ls2), "\n")
  cat("\n=== two-way ANOVA F-tests on the same model ===\n")
  if (inherits(ls2, "lm")) print(anova(ls2))
  cat("\n=== robustness: rank-transform ANOVA, F on rank(score) ~ arm * tier ===\n")
  lr <- tryCatch(lm(rank(score) ~ arm * tier, data = d), error = function(e) e)
  if (inherits(lr, "lm")) print(anova(lr)) else cat("failed:", conditionMessage(lr), "\n")
}
cat("\n=== glm(correct ~ arm * model, binomial) ===\n")
g <- tryCatch(glm(correct ~ arm * model, data = d, family = binomial), error = function(e) e)
if (inherits(g, "glm")) print(summary(g)$coefficients) else cat("model failed:", conditionMessage(g), "\n")
cat("\n=== anova lm(total_tokens ~ arm * model) ===\n")
l <- tryCatch(aov(total_tokens ~ arm * model, data = d[is.finite(d$total_tokens), ]), error = function(e) e)
if (inherits(l, "aov")) print(summary(l)) else cat("aov failed:", conditionMessage(l), "\n")
sink()

# ---------------------------------------------------------------------------
# 6. Experiment run dates (for reporting when the experiments were performed)
# ---------------------------------------------------------------------------
if (!is.null(d$timestamp) && any(nzchar(d$timestamp))) {
  ts <- as.POSIXct(d$timestamp, format = "%Y-%m-%d %H:%M:%S", tz = "")
  ts <- ts[!is.na(ts)]
  if (length(ts)) {
    day <- as.Date(ts, tz = "")  # bucket by LOCAL day (timestamps carry -0400; as.Date defaults to UTC)
    per_day <- as.data.frame(table(date = day), stringsAsFactors = FALSE)
    names(per_day) <- c("date", "n_runs")
    write.csv(per_day, "results/run_dates.csv", row.names = FALSE)
    rd <- c("Experiment run window",
            sprintf("  first run: %s", format(min(ts))),
            sprintf("  last run : %s", format(max(ts))),
            sprintf("  distinct days: %d  | total timestamped runs: %d",
                    length(unique(day)), length(ts)),
            "", "Runs per day:",
            apply(per_day, 1, function(r) sprintf("  %s : %s", r[1], r[2])))
    writeLines(rd, "results/run_dates.txt")
    cat(paste(rd, collapse = "\n"), "\n")
  }
}

cat("Analysis complete. Wrote results/stats_*.csv, run_dates.*, and results/stats_models.txt\n")
print(corr)
