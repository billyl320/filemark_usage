#!/usr/bin/env Rscript
# audit_versions.R — full audit of Claude model-version drift + dataset integrity.
#
# Hosted models are called by alias ("sonnet"/"opus"); the Claude CLI records the
# RESOLVED model id in every saved response (modelUsage key in response_raw.txt).
# This script extracts that id for every Claude run, joins it to the result CSVs,
# and reports: version x experiment x model x tier x day; within-pair version
# consistency; completeness/dupes/call_ok for all result CSVs; local edit-block
# format compliance; and the exact re-run list needed to make the main experiment
# uniformly claude-sonnet-5 + claude-opus-4-8.
#
# Outputs: results/version_audit.csv        (one row per Claude run)
#          results/rerun_sonnet5_ids.txt    (run_ids to re-run on Sonnet 5)
#          results/version_audit_report.txt (this printed report)
# Base R only. Read-only with respect to experiment data.

setwd(normalizePath("."))
options(width = 170)

sink("results/version_audit_report.txt", split = TRUE)
cat(sprintf("=== Version & integrity audit — %s ===\n\n", format(Sys.time(), "%Y-%m-%d %H:%M:%S%z")))

# ---- 1. extract resolved model id from every Claude run's raw response ------
raw_files <- Sys.glob("results/runs/claude_*/response_raw.txt")
ver_pat <- "claude-(sonnet|opus)-[0-9][0-9a-z-]*"   # e.g. claude-sonnet-5, claude-sonnet-4-6, claude-opus-4-8
resolve_one <- function(f) {
  txt <- paste(readLines(f, warn = FALSE), collapse = "\n")
  ids <- unique(regmatches(txt, gregexpr(ver_pat, txt))[[1]])
  if (length(ids) == 0) return(NA_character_)
  paste(sort(ids), collapse = "/")                 # >1 id in one response would be flagged
}
vers <- vapply(raw_files, resolve_one, character(1))
audit <- data.frame(run_id = basename(dirname(raw_files)),
                    resolved_version = unname(vers), stringsAsFactors = FALSE)
cat(sprintf("Claude raw responses scanned: %d\n", nrow(audit)))
multi <- audit[grepl("/", audit$resolved_version %||% ""), ]
`%||%` <- function(a, b) if (is.null(a)) b else a
cat(sprintf("Responses with >1 sonnet/opus id (should be 0): %d\n", nrow(multi)))
if (nrow(multi)) print(multi)

# ---- 2. join to the Claude result CSVs --------------------------------------
main_c <- read.csv("results/results_claude.csv", stringsAsFactors = FALSE)
eb_c   <- read.csv("results/results_claude_editblock.csv", stringsAsFactors = FALSE)
main_c$experiment <- "main (patch)"
eb_c$experiment   <- "editblock"
cl <- rbind(main_c, eb_c)
cl <- merge(cl, audit, by = "run_id", all.x = TRUE)
cl$day <- substr(cl$timestamp, 1, 10)
write.csv(cl[, c("run_id", "experiment", "model", "tier", "rep", "arm", "day",
                 "run_status", "resolved_version")],
          "results/version_audit.csv", row.names = FALSE)
cat(sprintf("\nCSV rows joined: %d (main %d + editblock %d) | rows with NO resolved id: %d\n",
            nrow(cl), nrow(main_c), nrow(eb_c), sum(is.na(cl$resolved_version))))

cat("\n--- resolved version x experiment x model ---\n")
print(table(paste(cl$experiment, cl$model), cl$resolved_version, useNA = "ifany"))
cat("\n--- resolved version x day (sonnet, main experiment) ---\n")
sm <- cl[cl$experiment == "main (patch)" & grepl("sonnet", cl$model), ]
print(table(sm$day, sm$resolved_version))
cat("\n--- resolved version x tier (sonnet, main experiment) ---\n")
print(table(sm$tier, sm$resolved_version))

# ---- 3. within-pair version consistency -------------------------------------
cat("\n--- within-pair version consistency (control vs treatment share a version) ---\n")
for (ex in unique(cl$experiment)) for (mod in unique(cl$model)) {
  s <- cl[cl$experiment == ex & cl$model == mod, c("task_id", "rep", "arm", "resolved_version")]
  if (!nrow(s)) next
  w <- reshape(s, idvar = c("task_id", "rep"), timevar = "arm", direction = "wide")
  w <- w[!is.na(w$resolved_version.control) & !is.na(w$resolved_version.treatment), ]
  mism <- sum(w$resolved_version.control != w$resolved_version.treatment)
  cat(sprintf("  %-13s %-14s complete pairs: %3d | version mismatches: %d\n", ex, mod, nrow(w), mism))
  if (mism) print(w[w$resolved_version.control != w$resolved_version.treatment, ])
}

# ---- 4. completeness / dupes / call_ok for ALL result CSVs -------------------
cat("\n--- dataset integrity (rows vs target, dupes, call_ok) ---\n")
chk <- function(path, target, label) {
  if (!file.exists(path)) { cat(sprintf("  %-28s MISSING\n", label)); return(invisible()) }
  d <- read.csv(path, stringsAsFactors = FALSE)
  cat(sprintf("  %-28s %4d/%4d rows (%s) | dupes: %d | call_ok==FALSE: %d | errors: %d\n",
              label, nrow(d), target,
              if (nrow(d) >= target) "COMPLETE" else "IN PROGRESS",
              sum(duplicated(d$run_id)), sum(d$call_ok == FALSE, na.rm = TRUE),
              sum(d$run_status == "error")))
}
chk("results/results_local.csv",            4680, "main local (patch)")
chk("results/results_claude.csv",           1872, "main Claude (patch)")
chk("results/results_claude_editblock.csv",  936, "Claude edit-block")
chk("results/results_local_editblock.csv",  2340, "local edit-block")

# ---- 5. local edit-block format compliance -----------------------------------
cat("\n--- local edit-block format compliance (>=1 SEARCH/REPLACE block parsed+applied) ---\n")
if (file.exists("results/results_local_editblock.csv")) {
  le <- read.csv("results/results_local_editblock.csv", stringsAsFactors = FALSE)
  agg <- aggregate(list(applied = le$run_status != "error"),
                   by = list(model = le$model), FUN = function(x)
                     sprintf("%d/%d = %.0f%%", sum(x), length(x), 100 * mean(x)))
  print(agg, right = FALSE)
  cat(sprintf("  (snapshot at %d/2340 rows — re-run this audit once the local job completes)\n", nrow(le)))
}

# ---- 6. the re-run list -------------------------------------------------------
rerun <- cl$run_id[cl$experiment == "main (patch)" &
                   !is.na(cl$resolved_version) & cl$resolved_version == "claude-sonnet-4-6"]
writeLines(sort(rerun), "results/rerun_sonnet5_ids.txt")
cat(sprintf("\n--- re-run list for version uniformity ---\n  %d sonnet-4-6 run_ids -> results/rerun_sonnet5_ids.txt\n", length(rerun)))
cat("  goal: main paper uniformly claude-sonnet-5 + claude-opus-4-8 (opus already uniform)\n")

# ---- 7. experiment -> paper placement map -------------------------------------
cat("\n--- experiment -> paper placement (paper/main.tex) ---\n")
cat("  main local (4,680) + main Claude (1,872)  -> Results Sec. IV: tab:tokens, fig:tokens,\n")
cat("      tab:correctness, fig:correctness, tab:tier, fig:tier, fig:runstatus;\n")
cat("      Methods Sec. III: tab:models, tab:tiers, fig:patch, fig:scoring, fig:workflow  [PUBLISHED IN DRAFT]\n")
cat("  Claude edit-block (936)                   -> Appendix A tab:editblock, to be REBUILT same-model\n")
cat("      (currently shows the 144-run validation with the confounded sonnet row)  [IN DRAFT, NEEDS REBUILD]\n")
cat("  local edit-block (2,340)                  -> Appendix A combined 7-model analysis:\n")
cat("      format-compliance outcome + token/score on applied runs  [INTENDED, NOT YET WRITTEN]\n")
cat("  preserved sonnet-4-6 rows (142)           -> Appendix A supplementary version-sensitivity note  [INTENDED]\n")
cat("  version disclosure                        -> Methods III tab:models + Experimental Environment\n")
cat("      + Threats paragraph (currently hedged as 'versions served during the study window')  [TO UPDATE]\n")

sink()
cat("\nWrote results/version_audit.csv, results/rerun_sonnet5_ids.txt, results/version_audit_report.txt\n")
