#!/usr/bin/env Rscript
# scale_checks.R: skewness of the run-level outcomes of the main experiment on the raw and on
# the log scale, per model (revision R1, FileMark round 4, 2026-10-31; ADDED, descriptive).
# It supports the statement in Section 2.1.5 of the paper that token counts, cost, and time
# are right-skewed and that the log removes most of the skew, beside the histogram figure of
# Appendix B (R/figures_r1.R, fig_r1_scale_hist.png). Skewness is the moment coefficient
# m3 / m2^1.5, as in R/analyze_hierarchical_freq.R. Logs as in the analysis: log(count + 1)
# for tokens, log(value) for seconds and cost. Reads only results/tokens_cost/r1_runs.csv.
#
#   Rscript R/scale_checks.R      # writes results/scale/skewness.csv

setwd(normalizePath("."))
OUT <- "results/scale"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
x <- read.csv("results/tokens_cost/r1_runs.csv", stringsAsFactors = FALSE)
MODELS <- c("claude-opus", "claude-sonnet", "qwen3-coder:30b", "qwen2.5-coder:14b", "gemma4:26b", "gemma3:27b", "llama3.1:latest")
skew <- function(v) { v <- v[is.finite(v)]; r <- v - mean(v); mean(r^3) / mean(r^2)^1.5 }
Q <- list("output tokens" = list(col = "out_tokens", lg = function(v) log(v + 1)),
          "total tokens" = list(col = "total_tokens_api", lg = function(v) log(v + 1)),
          "seconds per call" = list(col = "time_sec", lg = log),
          "cost via API" = list(col = "cost_api", lg = log))
rows <- list()
for (m in MODELS) for (q in names(Q)) {
  v <- x[[Q[[q]]$col]][x$model == m]; v <- v[!is.na(v)]
  if (!length(v)) next
  rows[[length(rows) + 1]] <- data.frame(model = m, outcome = q, n_runs = length(v), min = min(v), median = median(v), max = max(v),
                                         raw_skew = skew(v), log_skew = skew(Q[[q]]$lg(v)), stringsAsFactors = FALSE)
}
s <- do.call(rbind, rows)
write.csv(s, file.path(OUT, "skewness.csv"), row.names = FALSE)
cat("Run-level skewness, raw and log scale (main experiment):\n")
print(s[, c("model", "outcome", "n_runs", "raw_skew", "log_skew")], row.names = FALSE, digits = 3)
for (q in names(Q)) { z <- s[s$outcome == q, ]
  cat(sprintf("%-16s raw %5.2f to %5.2f | log %5.2f to %5.2f (max |log| %.2f)\n", q, min(z$raw_skew), max(z$raw_skew),
              min(z$log_skew), max(z$log_skew), max(abs(z$log_skew)))) }
