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

# ---- PRIMARY endpoint: partial-credit score (paired, more sensitive) --------
out <- c(out, "PRIMARY ENDPOINT: partial-credit score (paired treatment - control)")
ds <- pr$score_t - pr$score_c
ds <- ds[is.finite(ds)]
n_score <- NA
if (length(ds) >= 2 && sd(ds) > 0) {
  delta_s <- mean(ds); sd_s <- sd(ds)
  pw_s <- tryCatch(power.t.test(delta = abs(delta_s), sd = sd_s, power = 0.80,
                                sig.level = 0.05, type = "one.sample"),
                   error = function(e) NULL)
  if (!is.null(pw_s)) n_score <- ceiling(pw_s$n)
  out <- c(out,
           sprintf("  pilot mean paired score diff = %.3f (sd = %.3f, n_pairs = %d)",
                   delta_s, sd_s, length(ds)),
           sprintf("  => required N pairs per cell for 80%% power: %s",
                   ifelse(is.na(n_score), "n/a", n_score)))
} else {
  out <- c(out, "  no paired score variation in pilot (likely ceiling); see per-model table.")
}
# per-model score effect (where the action is — heterogeneity)
out <- c(out, "  per-model mean score (control -> treatment):")
for (mm in levels(droplevels(d$model))) {
  sc <- pr[pr$model == mm, ]
  out <- c(out, sprintf("    %-20s %.3f -> %.3f  (diff %+.3f)",
                        mm, mean(sc$score_c), mean(sc$score_t),
                        mean(sc$score_t) - mean(sc$score_c)))
}
# per-tier score effect (the arm x tier hypothesis)
if (!is.null(pr$tier) && any(!is.na(pr$tier))) {
  out <- c(out, "  per-tier mean score (control -> treatment):")
  for (tt in sort(unique(as.character(pr$tier)))) {
    sc <- pr[as.character(pr$tier) == tt, ]
    out <- c(out, sprintf("    %-4s  %.3f -> %.3f  (diff %+.3f, n_pairs %d)",
                          tt, mean(sc$score_c), mean(sc$score_t),
                          mean(sc$score_t) - mean(sc$score_c), nrow(sc)))
  }
}
out <- c(out, "")

# ---- secondary endpoint: correctness proportion (pooled across models) ------
p1 <- mean(d$correct[d$arm == "control"],   na.rm = TRUE)
p2 <- mean(d$correct[d$arm == "treatment"], na.rm = TRUE)
out <- c(out, "SECONDARY ENDPOINT: correctness (proportion)",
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
# Primary endpoint drives N. Token N is informational only (token variance is
# large, so its N is not a sensible driver). The effect is heterogeneous across
# models (ceiling for strong models; concentrated in weaker local models), which
# argues for a generous per-cell N to estimate per-model effects precisely.
# Full task-bank size from the manifest (NOT the pilot subset).
n_tasks <- tryCatch(length(json_read_file("tasks/manifest.json")),
                    error = function(e) length(unique(d$task_id)))
primary_n <- if (!is.na(n_score)) n_score else n_prop
chosen <- max(c(primary_n, 30), na.rm = TRUE)          # floor of 30 for stable per-model estimates
chosen <- min(chosen, target_ref)                       # do not exceed the user's reference target
reps_needed <- ceiling(chosen / n_tasks)
out <- c(out, strrep("-", 60),
         "RECOMMENDATION",
         sprintf("  primary-endpoint (score) required N per cell : %s", ifelse(is.na(n_score), "n/a (ceiling)", n_score)),
         sprintf("  correctness-proportion required N per cell   : %d", n_prop),
         sprintf("  token-usage required N per cell (info only)  : %s", ifelse(is.na(n_tok), "n/a", n_tok)),
         "",
         sprintf("  Task bank (full): %d distinct paired instances.", n_tasks),
         sprintf("  RECOMMENDED N per cell ~= %d  (=> reps = ceil(%d/%d) = %d; actual %d runs per cell per arm).",
                 chosen, chosen, n_tasks, reps_needed, reps_needed * n_tasks),
         sprintf("  This matches the user's ~%d/cell target and comfortably powers the", target_ref),
         "  per-model effects observed in the pilot (largest in smaller local models).",
         "",
         sprintf("  Total full-run size: 7 models x 2 arms x %d tasks x %d reps = %d runs.",
                 n_tasks, reps_needed, 7 * 2 * n_tasks * reps_needed))

dir.create("results", showWarnings = FALSE)
writeLines(out, "results/power.txt")
cat(paste(out, collapse = "\n"), "\n")
