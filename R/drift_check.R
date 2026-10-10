#!/usr/bin/env Rscript
# drift_check.R: the pre-registered hosted drift check (docs/REVISION_EXPERIMENTS.md,
# Section 4). One new replicate of control and treatment on the 18 T4-T6 tasks per
# Claude model (run_ids ending __editblock__r1, rep 1) is compared with the July main
# wave (13 replicates). A cell (model x arm) shows drift if EITHER
#   - its statistic, the median over the 18 tasks of log(new / July mean output tokens),
#     falls outside the cell's no-drift range AND its size (as a % change) is at least
#     half the model's minimum detectable token effect (7% Opus, 14% Sonnet); or
#   - 2 or more of its 18 tasks fail (are not correct) under lenient scoring.
# Lenient outcomes come from rescore.R on the drift runs (written by this script to
# results/rescore_lenient_drift.csv if missing). Writes results/drift_check.csv and .txt.
#
#   Rscript R/drift_check.R

setwd(normalizePath("."))
new <- read.csv("results/results_claude_r1.csv", stringsAsFactors = FALSE)
new <- new[grepl("__editblock__r1$", new$run_id) & new$arm %in% c("control", "treatment") & new$rep == 1, ]
jul <- read.csv("results/results_main_agentic.csv", stringsAsFactors = FALSE)
jul <- jul[jul$provider == "claude" & jul$tier %in% c("T4", "T5", "T6"), ]
if (nrow(new) < 72) cat(sprintf("note: %d of 72 drift-check runs present; evaluating what is there\n", nrow(new)))

len_csv <- "results/rescore_lenient_drift.csv"
if (!file.exists(len_csv) || nrow(read.csv(len_csv)) < nrow(new)) {
  tmp <- tempfile(fileext = ".csv"); write.csv(new, tmp, row.names = FALSE)
  system2("Rscript", c("R/rescore.R", "--mode", "lenient", "--csv", tmp, "--runs-dir", "results/runs_r1",
                       "--out", len_csv, "--cores", "4"), stdout = FALSE, stderr = FALSE)
}
len <- read.csv(len_csv, stringsAsFactors = FALSE)
new$lenient_status <- len$run_status[match(new$run_id, len$run_id)]

ranges <- data.frame(model = c("claude-opus", "claude-opus", "claude-sonnet", "claude-sonnet"),
                     arm = c("control", "treatment", "control", "treatment"),
                     lo = c(-0.141, -0.186, -0.344, -0.036), hi = c(0.104, 0.130, 0.269, 0.001),
                     half_mde = c(0.07, 0.07, 0.14, 0.14))
jm <- aggregate(out_tokens ~ model + arm + task_id, jul, mean)
rows <- lapply(seq_len(nrow(ranges)), function(k) {
  r <- ranges[k, ]; s <- new[new$model == r$model & new$arm == r$arm, ]
  ref <- jm[jm$model == r$model & jm$arm == r$arm, ]
  lr <- log(s$out_tokens / ref$out_tokens[match(s$task_id, ref$task_id)])
  stat <- exp(median(lr, na.rm = TRUE)) - 1
  fails <- sum(s$lenient_status != "correct", na.rm = TRUE)
  tok_flag <- (stat < r$lo || stat > r$hi) && abs(stat) >= r$half_mde
  data.frame(model = r$model, arm = r$arm, tasks = nrow(s), median_change = round(stat, 4),
             range_lo = r$lo, range_hi = r$hi, half_mde = r$half_mde, token_flag = tok_flag,
             lenient_failures = fails, failure_flag = fails >= 2, drift = tok_flag || fails >= 2,
             strict_failures = sum(s$run_status != "correct"))
})
tab <- do.call(rbind, rows)
write.csv(tab, "results/drift_check.csv", row.names = FALSE)
out <- c(sprintf("Hosted drift check (%s): %d runs", format(Sys.time(), "%Y-%m-%d %H:%M"), nrow(new)),
  sprintf("  %-13s %-9s tasks %2d  median change %+6.1f%% (no-drift range %+.1f%% to %+.1f%%, half MDE %.0f%%)  lenient failures %d  -> %s",
          tab$model, tab$arm, tab$tasks, 100 * tab$median_change, 100 * tab$range_lo, 100 * tab$range_hi,
          100 * tab$half_mde, tab$lenient_failures, ifelse(tab$drift, "DRIFT", "no drift")),
  if (any(tab$drift)) "VERDICT: drift flagged; re-running the references (216 calls) needs the author's approval" else
    "VERDICT: no drift flagged; the July references are reused as pre-registered")
writeLines(out, "results/drift_check.txt"); cat(out, sep = "\n")
