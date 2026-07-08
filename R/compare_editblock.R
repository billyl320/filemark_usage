#!/usr/bin/env Rscript
# compare_editblock.R — full seven-model contract comparison: the main
# experiment's function-patch contract vs the edit-block (SEARCH/REPLACE)
# contract, on the identical T4-T6 cells (36 tasks x 2 arms x 13 reps... 18
# large-tier tasks). Both edit-block datasets are complete:
#   results/results_claude_editblock.csv (936 rows, claude-sonnet-5/opus-4-8)
#   results/results_local_editblock.csv  (2,340 rows, 5 local models)
# Main-experiment cells are version-uniform after the 2026-07-07 re-run.
#
# Outputs:
#   results/stats_editblock_compliance.csv  format compliance by model x arm
#   results/stats_editblock_compare.csv     paired token/score by model x contract
#   results/stats_sonnet_version_note.csv   sonnet-4.6 vs sonnet-5, same 142 cells
# Base R only. See docs/EDITBLOCK_VALIDATION.md.

setwd(normalizePath("."))
options(width = 170)

eb <- rbind(read.csv("results/results_claude_editblock.csv", stringsAsFactors = FALSE),
            read.csv("results/results_local_editblock.csv",  stringsAsFactors = FALSE))
mm <- rbind(read.csv("results/results_claude.csv", stringsAsFactors = FALSE),
            read.csv("results/results_local.csv",  stringsAsFactors = FALSE))
mm <- mm[mm$tier %in% c("T4", "T5", "T6"), ]           # identical cells only
stopifnot(sort(unique(eb$task_id)) %in% sort(unique(mm$task_id)))

# ---- 1. format compliance (did >=1 edit apply / did the patch splice?) ------
# Under either contract a run_status of "error" means the returned edit could
# not be turned into a runnable candidate (unparseable blocks / no matching
# function), so "applied" is the contract-compliance outcome.
compliance <- function(d, label) {
  a <- aggregate(list(applied_rate = d$run_status != "error"),
                 by = list(model = d$model, arm = d$arm), FUN = mean)
  a$contract <- label
  a$applied_rate <- round(a$applied_rate, 4)
  a
}
comp <- rbind(compliance(mm, "patch"), compliance(eb, "editblock"))
comp <- comp[order(comp$model, comp$contract, comp$arm), c("model", "contract", "arm", "applied_rate")]
write.csv(comp, "results/stats_editblock_compliance.csv", row.names = FALSE)

# ---- 2. paired token/score comparison, conditional on compliance ------------
# Pairs (task x rep) where BOTH arms applied under the given contract; the
# token effect is then a within-pair contrast on comparable, runnable output.
paired <- function(d) {
  oc <- d[d$arm == "control",   c("model", "task_id", "rep", "out_tokens", "score", "run_status")]
  ot <- d[d$arm == "treatment", c("model", "task_id", "rep", "out_tokens", "score", "run_status")]
  merge(oc, ot, by = c("model", "task_id", "rep"), suffixes = c(".c", ".t"))
}
summarize_contract <- function(d, label) {
  m <- paired(d)
  m <- m[m$run_status.c != "error" & m$run_status.t != "error" &
         is.finite(m$out_tokens.c) & is.finite(m$out_tokens.t) & m$out_tokens.c > 0, ]
  out <- data.frame()
  for (mod in sort(unique(m$model))) {
    s <- m[m$model == mod, ]
    if (nrow(s) < 5) {
      out <- rbind(out, data.frame(contract = label, model = mod, n_pairs = nrow(s),
        tok_control = NA, tok_treatment = NA, tok_pct = NA,
        score_control = NA, score_treatment = NA, wilcoxon_p = NA))
      next
    }
    wp <- tryCatch(suppressWarnings(
            wilcox.test(s$out_tokens.t, s$out_tokens.c, paired = TRUE)$p.value),
          error = function(e) NA)
    out <- rbind(out, data.frame(
      contract = label, model = mod, n_pairs = nrow(s),
      tok_control = round(mean(s$out_tokens.c), 0),
      tok_treatment = round(mean(s$out_tokens.t), 0),
      tok_pct = round(100 * (mean(s$out_tokens.t) / mean(s$out_tokens.c) - 1), 1),
      score_control = round(mean(s$score.c), 3),
      score_treatment = round(mean(s$score.t), 3),
      wilcoxon_p = signif(wp, 3)))
  }
  out
}
res <- rbind(summarize_contract(mm, "patch"), summarize_contract(eb, "editblock"))
write.csv(res, "results/stats_editblock_compare.csv", row.names = FALSE)

# ---- 3. sonnet version sensitivity: 4.6 vs 5 on the SAME 142 cells ----------
arch <- read.csv("results/results_claude_sonnet46.csv", stringsAsFactors = FALSE)
cur  <- read.csv("results/results_claude.csv", stringsAsFactors = FALSE)
rer  <- cur[cur$run_id %in% arch$run_id, ]             # same run_ids, re-run on sonnet-5
v <- merge(arch[, c("run_id", "arm", "tier", "out_tokens", "score", "run_status")],
           rer[,  c("run_id", "out_tokens", "score", "run_status")],
           by = "run_id", suffixes = c(".v46", ".v5"))
vn <- do.call(rbind, lapply(split(v, v$arm), function(s) data.frame(
  arm = s$arm[1], n = nrow(s),
  tok_v46 = round(mean(s$out_tokens.v46, na.rm = TRUE), 0),
  tok_v5  = round(mean(s$out_tokens.v5,  na.rm = TRUE), 0),
  tok_pct = round(100 * (mean(s$out_tokens.v5, na.rm = TRUE) /
                         mean(s$out_tokens.v46, na.rm = TRUE) - 1), 1),
  score_v46 = round(mean(s$score.v46), 3), score_v5 = round(mean(s$score.v5), 3),
  wilcoxon_p = signif(suppressWarnings(
    wilcox.test(s$out_tokens.v5, s$out_tokens.v46, paired = TRUE)$p.value), 3))))
write.csv(vn, "results/stats_sonnet_version_note.csv", row.names = FALSE)

# ---- report ------------------------------------------------------------------
cat("=== Format compliance (applied rate) by model x contract x arm ===\n")
print(comp, row.names = FALSE)
cat("\n=== Paired token/score, both-arms-applied pairs, same T4-T6 cells ===\n")
print(res, row.names = FALSE)
cat("\n=== Sonnet 4.6 -> 5, same 142 main-experiment cells ===\n")
print(vn, row.names = FALSE)
cat("\nWrote stats_editblock_compliance.csv, stats_editblock_compare.csv, stats_sonnet_version_note.csv\n")
