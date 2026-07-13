#!/usr/bin/env Rscript
# diagnostics_tokens.R — reproducible source for the token-distribution
# diagnostics and the parametric sensitivity check quoted in the paper's
# Token Efficiency section: kurtosis and Shapiro-Wilk of the paired
# output-token differences, and per-model paired t-tests on log-ratios
# (geometric-mean change).
#
# Why log-ratios / a geometric mean, given the nonparametric analysis plan?
# These t-tests are NOT primary analyses — they are the parametric SENSITIVITY
# check the paper's analysis plan promises (Sec. II-G: "Parametric analogues
# are computed only as sensitivity checks"). Raw paired token differences are
# grossly non-normal (kurtosis ~12), which is exactly why the primary tests
# are rank-based; a paired t-test is only defensible after a
# variance-stabilizing transform. Token counts are positive and treatment
# effects are multiplicative, so the natural transform is the log of the
# per-pair ratio, and the mean of log-ratios back-transforms to the
# geometric-mean change (e.g., "treatment multiplies output by x0.49").
# Primary analyses remain the rank-based tests in analyze.R. Base R only.
#
# Usage: Rscript R/diagnostics_tokens.R [results CSV]   (default: main composite)

setwd(normalizePath("."))
args <- commandArgs(trailingOnly = TRUE)
path <- if (length(args) >= 1) args[1] else "results/results_main_agentic.csv"
d <- read.csv(path, stringsAsFactors = FALSE)

oc <- d[d$arm == "control",   c("model", "task_id", "rep", "out_tokens")]
ot <- d[d$arm == "treatment", c("model", "task_id", "rep", "out_tokens")]
m <- merge(oc, ot, by = c("model", "task_id", "rep"), suffixes = c(".c", ".t"))
m <- m[is.finite(m$out_tokens.c) & is.finite(m$out_tokens.t), ]

sink("results/stats_token_diagnostics.txt", split = TRUE)
cat(sprintf("Token diagnostics — %s (%d pairs)\n\n", path, nrow(m)))

## 1. normality diagnostics of the paired differences (justifies rank tests)
dif <- m$out_tokens.t - m$out_tokens.c
kurt <- mean((dif - mean(dif))^4) / (sd(dif)^4)
set.seed(1)  # shapiro.test caps n at 5000; fixed seed makes the sample reproducible
sw <- shapiro.test(if (length(dif) > 5000) sample(dif, 5000) else dif)$p.value
cat(sprintf("paired out-token differences: kurtosis = %.1f | Shapiro-Wilk p = %.2g (seeded n<=5000 sample)\n\n",
            kurt, sw))

## 2. parametric sensitivity check: paired t-tests on per-pair log-ratios
cat("per-model log-ratio t-tests (geometric-mean change; positive-token pairs):\n")
for (mod in sort(unique(m$model))) {
  s <- m[m$model == mod & m$out_tokens.c > 0 & m$out_tokens.t > 0, ]
  lr <- log(s$out_tokens.t / s$out_tokens.c)
  tt <- t.test(lr)
  cat(sprintf("  %-20s n=%3d | geo-mean change %+6.1f%% | t-test p = %.2g\n",
              mod, nrow(s), 100 * (exp(mean(lr)) - 1), tt$p.value))
}
sink()
cat("\nWrote results/stats_token_diagnostics.txt\n")
