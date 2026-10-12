#!/usr/bin/env Rscript
# sensitivity_new_arms.R: minimum detectable effects (MDE) of the new arms
# (docs/REVISION_EXPERIMENTS.md, Section 7): a new arm at 3 replicates against a
# 13-replicate reference, 18 tasks (T4-T6), alpha 0.05 two-sided, power 0.80.
#
# Method (the one behind the hosted values of Section 7, written down here): per model,
# from the reference data, the between-task variance of the arm effect is the variance
# of the task-level treatment-minus-control differences less the replicate noise in
# them (sigma_w^2 x 2/13); the expected variance of a new-arm difference adds replicate
# noise sigma_w^2 x (1/3 + 1/13); MDE = (t_.975 + t_.80, 17 df) x SD / sqrt(18).
# sigma_w^2 is the mean within-cell replicate variance. Tokens on log(out + 1),
# reported as a % change; correctness as percentage points.
#
# Gate: the Claude rows must reproduce Section 7 (Opus tokens 14.3%, Sonnet tokens
# 28.8%, Sonnet strict correctness 11.3 points) before any local value is reported.
#
#   Rscript R/sensitivity_new_arms.R      # after R/build_r1_datasets.R
# Writes results/power/new_arm_mde.csv and new_arm_mde.txt.

setwd(normalizePath("."))
d <- read.csv("results/results_main_agentic_r1.csv", stringsAsFactors = FALSE)
len <- read.csv("results/rescore_lenient_main_r1.csv", stringsAsFactors = FALSE)
d <- d[d$tier %in% c("T4", "T5", "T6"), ]
d$lt <- log(d$out_tokens + 1)
d$cor_strict <- as.numeric(d$run_status == "correct")
d$cor_lenient <- as.numeric(len$run_status[match(d$run_id, len$run_id)] == "correct")
k <- qt(0.975, 17) + qt(0.80, 17)

mde <- function(x, v) {
  tm <- tapply(x[[v]], list(x$task_id, x$arm), mean)
  if (!all(c("control", "treatment") %in% colnames(tm)) || nrow(tm) != 18) return(NA_real_)
  s2w <- mean(tapply(x[[v]], list(x$task_id, x$arm), var), na.rm = TRUE)
  diff <- tm[, "treatment"] - tm[, "control"]
  vte <- max(var(diff) - s2w * 2 / 13, 0)
  k * sqrt(vte + s2w * (1 / 3 + 1 / 13)) / sqrt(18)
}
rows <- lapply(sort(unique(d$model)), function(m) {
  x <- d[d$model == m & !is.na(d$out_tokens), ]
  st <- function(v) { y <- d[d$model == m, v]; if (all(y == 0, na.rm = TRUE)) "floor" else if (all(y == 1, na.rm = TRUE)) "ceiling" else "" }
  data.frame(model = m, source = paste(sort(unique(d$source[d$model == m])), collapse = "+"),
             tokens_pct = round(100 * (exp(mde(x, "lt")) - 1), 1),
             correct_strict_pts = round(100 * mde(d[d$model == m, ], "cor_strict"), 1), strict_note = st("cor_strict"),
             correct_lenient_pts = round(100 * mde(d[d$model == m, ], "cor_lenient"), 1), lenient_note = st("cor_lenient"))
})
tab <- do.call(rbind, rows)
op <- tab[tab$model == "claude-opus", ]; so <- tab[tab$model == "claude-sonnet", ]
gate <- isTRUE(op$tokens_pct == 14.3) && isTRUE(so$tokens_pct == 28.8) && isTRUE(so$correct_strict_pts == 11.3)
dir.create("results/power", showWarnings = FALSE)
write.csv(tab, "results/power/new_arm_mde.csv", row.names = FALSE)
fmt <- function(v, note) ifelse(note != "", paste0(note, " (no contrast possible)"), sprintf("%.1f points", v))
out <- c("Minimum detectable effects of a new arm (3 replicates) against the 13-replicate reference, 18 tasks (T4-T6),",
         "alpha 0.05 two-sided, power 0.80; corrected data (results/results_main_agentic_r1.csv).",
         sprintf("  %-18s tokens %5.1f%% | correctness strict %s | lenient %s", tab$model, tab$tokens_pct,
                 fmt(tab$correct_strict_pts, tab$strict_note), fmt(tab$correct_lenient_pts, tab$lenient_note)),
         sprintf("GATE (hosted rows reproduce Section 7: 14.3%%, 28.8%%, 11.3 points): %s", if (gate) "PASS" else "FAIL"))
writeLines(out, "results/power/new_arm_mde.txt"); cat(out, sep = "\n")
if (!gate) quit(save = "no", status = 1)
