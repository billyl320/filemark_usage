#!/usr/bin/env Rscript
# compare_editblock.R — compare the Claude-only edit-block validation study
# (results/results_claude_editblock.csv) against the SAME cells of the main
# experiment (patch contract): T4-T6, claude-sonnet + claude-opus, reps 1-2.
# Base R only. See docs/EDITBLOCK_VALIDATION.md.

setwd(normalizePath("."))

eb <- read.csv("results/results_claude_editblock.csv", stringsAsFactors = FALSE)
mm <- do.call(rbind, lapply(Filter(file.exists,
        c("results/results_claude.csv", "results/results.csv")),
        function(f) read.csv(f, stringsAsFactors = FALSE)))

# restrict main data to the matching cells (same tasks/models/reps as the study)
mm <- mm[mm$task_id %in% unique(eb$task_id) &
         mm$model %in% unique(eb$model) &
         mm$rep %in% unique(eb$rep), ]

paired_pct <- function(d) {
  oc <- d[d$arm == "control",   c("model", "task_id", "rep", "out_tokens", "score", "run_status")]
  ot <- d[d$arm == "treatment", c("model", "task_id", "rep", "out_tokens", "score", "run_status")]
  m <- merge(oc, ot, by = c("model", "task_id", "rep"), suffixes = c(".c", ".t"))
  m
}

summarize_contract <- function(d, label) {
  m <- paired_pct(d)
  out <- data.frame()
  for (mod in sort(unique(m$model))) {
    s <- m[m$model == mod & is.finite(m$out_tokens.c) & is.finite(m$out_tokens.t) &
           m$out_tokens.c > 0, ]
    if (!nrow(s)) next
    wp <- tryCatch(wilcox.test(s$out_tokens.t, s$out_tokens.c, paired = TRUE)$p.value,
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

res <- rbind(summarize_contract(mm, "patch (main)"),
             summarize_contract(eb, "editblock"))
# error rates by model/arm (patch-parse or edit-apply failures show up here)
err <- aggregate(list(error_rate = eb$run_status == "error",
                      runs_fail_rate = eb$run_status == "runs_fail"),
                 by = list(model = eb$model, arm = eb$arm), FUN = mean)

write.csv(res, "results/stats_editblock_compare.csv", row.names = FALSE)
cat("=== Token & score comparison (same cells: T4-T6, Claude, reps as run) ===\n")
print(res, row.names = FALSE)
cat("\n=== Edit-block error rates (apply/parse failures included) ===\n")
print(err, row.names = FALSE)
cat("\nWrote results/stats_editblock_compare.csv\n")
