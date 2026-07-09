#!/usr/bin/env Rscript
# appendix_patch_stats.R — numbers for the paper's appendix on the
# function-patch (+ R splice) contract: the ORIGINAL T4-T6 wave in
# results_local.csv / results_claude.csv. The main paper's T4-T6 results use
# the edit-block wave (results_main_agentic.csv); this script summarizes the
# patch wave those cells replaced. Full patch-design stats (all tiers) are
# reproducible with `Rscript R/analyze.R` (no argument, auto-discovers the
# original CSVs) and are preserved at commit ffee293b. Base R only.

setwd(normalizePath("."))
options(width = 170)

d <- rbind(read.csv("results/results_local.csv",  stringsAsFactors = FALSE),
           read.csv("results/results_claude.csv", stringsAsFactors = FALSE))
d <- d[d$tier %in% c("T4", "T5", "T6"), ]

oc <- d[d$arm == "control",   c("model", "task_id", "rep", "tier", "out_tokens", "score", "run_status")]
ot <- d[d$arm == "treatment", c("model", "task_id", "rep", "tier", "out_tokens", "score", "run_status")]
m <- merge(oc, ot, by = c("model", "task_id", "rep", "tier"), suffixes = c(".c", ".t"))

## per-model paired summary on the patch wave (unconditional: every pair)
rows <- lapply(sort(unique(m$model)), function(mod) {
  s <- m[m$model == mod & is.finite(m$out_tokens.c) & is.finite(m$out_tokens.t) & m$out_tokens.c > 0, ]
  wp <- tryCatch(suppressWarnings(
          wilcox.test(s$out_tokens.t, s$out_tokens.c, paired = TRUE)$p.value),
        error = function(e) NA)
  data.frame(model = mod, n_pairs = nrow(s),
             tok_control = round(mean(s$out_tokens.c), 0),
             tok_treatment = round(mean(s$out_tokens.t), 0),
             tok_pct = round(100 * (mean(s$out_tokens.t) / mean(s$out_tokens.c) - 1), 1),
             score_control = round(mean(s$score.c), 3),
             score_treatment = round(mean(s$score.t), 3),
             correct_control = round(mean(s$run_status.c == "correct"), 3),
             correct_treatment = round(mean(s$run_status.t == "correct"), 3),
             wilcoxon_p = signif(wp, 3))
})
per_model <- do.call(rbind, rows)
write.csv(per_model, "results/stats_patch_contract.csv", row.names = FALSE)

## pooled per-tier score contrast on the patch wave (the +0.191 T4 story)
tiers <- do.call(rbind, lapply(c("T4", "T5", "T6"), function(ti) {
  s <- m[m$tier == ti, ]
  wp <- tryCatch(suppressWarnings(
          wilcox.test(s$score.t, s$score.c, paired = TRUE)$p.value), error = function(e) NA)
  data.frame(tier = ti, n_pairs = nrow(s),
             score_control = round(mean(s$score.c), 3),
             score_treatment = round(mean(s$score.t), 3),
             score_diff = round(mean(s$score.t) - mean(s$score.c), 3),
             wilcoxon_p = signif(wp, 3))
}))
write.csv(tiers, "results/stats_patch_contract_tiers.csv", row.names = FALSE)

cat("=== Function-patch wave, per model (T4-T6, paired) ===\n")
print(per_model, row.names = FALSE)
cat("\n=== Function-patch wave, pooled score by tier ===\n")
print(tiers, row.names = FALSE)
cat("\nWrote stats_patch_contract.csv, stats_patch_contract_tiers.csv\n")
