#!/usr/bin/env Rscript
# power.R — pilot-based power analysis (base R: power.prop.test / power.t.test).
# Reads results/results.csv (pilot data), estimates effect sizes, and writes
# results/power.txt with the required N per cell for the planned full run.

setwd(normalizePath("."))
source("R/json_min.R"); source("R/config.R"); source("R/analysis_common.R")

args <- commandArgs(trailingOnly = TRUE)
results_path <- if (length(args) >= 1) args[1] else RESULTS_CSV
target_ref   <- 100   # user's prior expectation, for reference

d <- load_results(results_path)
pr <- make_pairs(d)

out <- c("FileMark experiment — power analysis",
         paste0("Generated: ", Sys.time()),
         paste0("Pilot source: ", results_path),
         strrep("=", 60), "")

# ---- primary endpoint: correctness proportion (pooled across models) --------
p1 <- mean(d$correct[d$arm == "control"],   na.rm = TRUE)
p2 <- mean(d$correct[d$arm == "treatment"], na.rm = TRUE)
out <- c(out, "PRIMARY ENDPOINT: correctness (proportion)",
         sprintf("  pilot p_control   = %.3f (n=%d)", p1, sum(d$arm == "control")),
         sprintf("  pilot p_treatment = %.3f (n=%d)", p2, sum(d$arm == "treatment")))

# If the pilot shows no/!=detectable difference, fall back to a planning effect.
eff_used <- NULL
n_prop <- NA
if (is.finite(p1) && is.finite(p2) && abs(p1 - p2) > 1e-6 && p1 > 0 && p1 < 1 && p2 > 0 && p2 < 1) {
  pw <- tryCatch(power.prop.test(p1 = p1, p2 = p2, power = 0.80, sig.level = 0.05),
                 error = function(e) NULL)
  if (!is.null(pw)) { n_prop <- ceiling(pw$n); eff_used <- sprintf("observed pilot effect (%.3f vs %.3f)", p1, p2) }
}
if (is.na(n_prop)) {
  # planning effect: detect a 15-percentage-point improvement around observed control rate
  base_p <- if (is.finite(p1) && p1 > 0 && p1 < 1) p1 else 0.50
  p2p <- min(0.99, base_p + 0.15)
  pw <- power.prop.test(p1 = base_p, p2 = p2p, power = 0.80, sig.level = 0.05)
  n_prop <- ceiling(pw$n)
  eff_used <- sprintf("planning effect: %.2f -> %.2f (+15 pts; pilot effect not estimable)", base_p, p2p)
}
out <- c(out,
         sprintf("  effect basis: %s", eff_used),
         sprintf("  => required N per cell (per model x arm) for 80%% power, alpha=0.05: %d", n_prop),
         "")

# ---- secondary endpoint: token usage (paired difference) --------------------
out <- c(out, "SECONDARY ENDPOINT: token usage (paired treatment - control)")
dt <- pr$tokens_t - pr$tokens_c
dt <- dt[is.finite(dt)]
n_tok <- NA
if (length(dt) >= 2 && sd(dt) > 0) {
  delta <- mean(dt); s <- sd(dt)
  # paired t power: treat as one-sample t on the differences
  pw2 <- tryCatch(power.t.test(delta = abs(delta), sd = s, power = 0.80,
                               sig.level = 0.05, type = "one.sample"),
                  error = function(e) NULL)
  if (!is.null(pw2)) n_tok <- ceiling(pw2$n)
  out <- c(out,
           sprintf("  pilot mean paired diff = %.1f tokens (sd = %.1f, n_pairs = %d)", delta, s, length(dt)),
           sprintf("  => required N pairs (per model) for 80%% power: %s",
                   ifelse(is.na(n_tok), "n/a", n_tok)))
} else {
  out <- c(out, "  insufficient paired token variation in pilot to estimate.")
}
out <- c(out, "")

# ---- recommendation ---------------------------------------------------------
rec <- max(c(n_prop, n_tok), na.rm = TRUE)
rec_capped <- rec
out <- c(out, strrep("-", 60),
         sprintf("RECOMMENDED N per cell (per model x arm): %d", rec),
         sprintf("User reference target: %d per cell (%d per model across both arms)", target_ref, 2 * target_ref),
         sprintf("Tasks available: %d distinct instances; reps needed ~= ceil(N / n_tasks).",
                 length(unique(d$task_id))),
         "",
         "Interpretation: run the full experiment with the larger of the",
         "correctness- and token-driven N. The harness reaches N via",
         "reps = ceil(N / n_tasks) over the paired task bank.")

dir.create("results", showWarnings = FALSE)
writeLines(out, "results/power.txt")
cat(paste(out, collapse = "\n"), "\n")
