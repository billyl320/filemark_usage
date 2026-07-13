#!/usr/bin/env Rscript
# figures.R — base graphics only (no ggplot2). Writes results/plots/*.png.
# All figures use large, bold text for print legibility (reviewer feedback).

setwd(normalizePath("."))
source("R/json_min.R"); source("R/config.R"); source("R/analysis_common.R")

args <- commandArgs(trailingOnly = TRUE)
results_path <- if (length(args) >= 1) args[1] else NULL
plotdir <- "results/plots"
dir.create(plotdir, showWarnings = FALSE, recursive = TRUE)

d  <- load_results(results_path)
pr <- make_pairs(d)
models <- levels(droplevels(d$model))
short  <- function(m) sub("^claude-", "", sub(":latest$", "", m))
cols   <- c(control = "grey70", treatment = "steelblue")

# ---- shared big/bold styling ------------------------------------------------
open_png <- function(file, w = 1600, h = 1050) {
  png(file.path(plotdir, file), width = w, height = h, res = 150, pointsize = 19)
}
bold_par <- function(...) {
  par(font.axis = 2, font.lab = 2, font.main = 2,
      cex.axis = 1.05, cex.lab = 1.15, cex.main = 1.2, lwd = 2, ...)
}
# significance stars from a p-value
stars_of <- function(p) {
  if (is.na(p)) return("")
  if (p < 0.001) "***" else if (p < 0.01) "**" else if (p < 0.05) "*" else "n.s."
}

# ---------------------------------------------------------------------------
# fig_correctness — correctness rate by model x arm with CI bars
# (paper: \ref{fig:correctness}; float numbers shift, so no hard numbers here)
# ---------------------------------------------------------------------------
rate <- matrix(NA, 2, length(models), dimnames = list(c("control", "treatment"), models))
lo <- hi <- rate
for (mm in models) for (aa in c("control", "treatment")) {
  sub <- d[d$model == mm & d$arm == aa, ]
  x <- sum(sub$correct); n <- nrow(sub)
  rate[aa, mm] <- if (n) x / n else NA
  ci <- prop_ci(x, n); lo[aa, mm] <- ci[1]; hi[aa, mm] <- ci[2]
}
open_png("fig_correctness.png")
bold_par(mar = c(7.5, 4.5, 3, 1))
bp <- barplot(rate, beside = TRUE, col = cols, ylim = c(0, 1.28),
              names.arg = rep("", length(models)), ylab = "Correctness rate",
              main = "Correctness by model and arm", yaxt = "n")
axis(2, at = seq(0, 1, 0.2), font = 2)
# 45-degree model labels (reviewer feedback)
text(x = colMeans(bp), y = -0.04, labels = short(models),
     srt = 45, adj = 1, xpd = TRUE, font = 2, cex = 1.05)
arrows(bp, lo, bp, hi, angle = 90, code = 3, length = 0.04, col = "black", lwd = 2)
# legend inside the reserved 1.05-1.28 band so it cannot be cut off
legend(x = mean(range(bp)), y = 1.27, xjust = 0.5,
       legend = c("Control", "Treatment (FileMark)"), fill = cols,
       bty = "n", horiz = TRUE, text.font = 2, cex = 1.1, xpd = TRUE)
dev.off()

# ---------------------------------------------------------------------------
# fig_tokens — OUTPUT-token boxplots by arm, per model, with paired-Wilcoxon
# significance cues per panel (paper: \ref{fig:tokens}). The y-axis is
# log-scaled for VISUALIZATION ONLY; primary analyses are rank-based tests on
# untransformed counts (see R/diagnostics_tokens.R for the sensitivity checks).
# ---------------------------------------------------------------------------
oc <- d[d$arm == "control",   c("model", "task_id", "tier", "rep", "out_tokens")]
ot <- d[d$arm == "treatment", c("model", "task_id", "tier", "rep", "out_tokens")]
mtok <- merge(oc, ot, by = c("model", "task_id", "tier", "rep"), suffixes = c(".c", ".t"))
mtok <- mtok[is.finite(mtok$out_tokens.c) & is.finite(mtok$out_tokens.t) &
             mtok$out_tokens.c > 0 & mtok$out_tokens.t > 0, ]

# rendered large and placed as a two-column figure* in the paper
png(file.path(plotdir, "fig_tokens.png"), width = 2600, height = 1500,
    res = 150, pointsize = 26)
nm <- length(models)
par(mfrow = c(2, 4), oma = c(0, 0, 3, 0))
bold_par(mar = c(2.6, 4.2, 3, 0.8))
for (mm in models) {
  s <- mtok[mtok$model == mm, ]
  if (!nrow(s)) { plot.new(); next }
  wp <- tryCatch(wilcox.test(s$out_tokens.t, s$out_tokens.c, paired = TRUE)$p.value,
                 error = function(e) NA)
  sig <- stars_of(wp)
  boxplot(list(control = s$out_tokens.c, treatment = s$out_tokens.t),
          col = cols, log = "y", ylab = "output tokens",
          main = short(mm), cex.main = 1.25, outcol = "grey55", lwd = 1.6)
  usr <- par("usr")   # y-limits are log10 under log="y"
  # significance annotation at a FIXED spot near the panel bottom (consistent
  # across models; never overlaps the boxes, which sit higher on the log axis)
  text(1.5, 10^(usr[3] + 0.06 * (usr[4] - usr[3])), sig, cex = 1.6, font = 2,
       col = if (sig %in% c("", "n.s.")) "grey40" else "black")
}
# legend panel in the last (empty) grid cell (short lines so nothing clips)
plot.new(); par(font = 2, xpd = NA)
legend("center", legend = c("control", "treatment (FileMark)",
       "*** p<0.001", "** p<0.01", "* p<0.05", "n.s. = not significant"),
       fill = c(cols, NA, NA, NA, NA), border = c("black", "black", NA, NA, NA, NA),
       bty = "n", cex = 1.05, text.font = 2)
mtext("Output-token usage by arm (log-scaled axis for display; lower is better)",
      outer = TRUE, cex = 1.25, font = 2)
dev.off()

# ---------------------------------------------------------------------------
# fig_interaction — arm x model interaction on correctness (diagnostic; not
# placed in the paper)
# ---------------------------------------------------------------------------
open_png("fig_interaction.png", w = 1500, h = 1000)
bold_par(mar = c(4, 4.5, 3, 9.5))
agg <- aggregate(correct ~ arm + model, data = d, FUN = mean)
interaction.plot(agg$arm, agg$model, agg$correct, type = "b", pch = 19, lwd = 2.5,
                 cex = 1.4, xlab = "Arm", ylab = "Mean correctness",
                 trace.label = "model",
                 main = "Arm x model interaction (correctness)", legend = FALSE)
legend("right", legend = short(levels(droplevels(d$model))), lty = 1, pch = 19,
       lwd = 2.5, col = seq_along(models), bty = "n", xpd = TRUE,
       inset = -0.33, cex = 1.0, text.font = 2)
dev.off()

# ---------------------------------------------------------------------------
# fig_forest — per-model correctness risk differences (diagnostic; not placed
# in the paper)
# ---------------------------------------------------------------------------
rd <- lapply(models, function(mm) {
  sub <- pr[pr$model == mm, ]
  n <- nrow(sub); diff <- mean(sub$correct_t) - mean(sub$correct_c)
  se <- sqrt((mean(sub$correct_c) * (1 - mean(sub$correct_c)) +
              mean(sub$correct_t) * (1 - mean(sub$correct_t))) / n)
  c(diff = diff, lo = diff - 1.96 * se, hi = diff + 1.96 * se)
})
rd <- do.call(rbind, rd); rownames(rd) <- models
open_png("fig_forest.png", w = 1400, h = 950)
bold_par(mar = c(4.5, 10.5, 3, 2))
yy <- seq_len(nrow(rd))
plot(rd[, "diff"], yy, xlim = range(c(rd), 0, na.rm = TRUE), yaxt = "n", pch = 19,
     cex = 1.6, xlab = "Risk difference (treatment - control)", ylab = "",
     main = "FileMark effect on correctness by model")
abline(v = 0, lty = 2, col = "grey50", lwd = 2)
segments(rd[, "lo"], yy, rd[, "hi"], yy, lwd = 3)
axis(2, at = yy, labels = short(models), las = 2)
dev.off()

# ---------------------------------------------------------------------------
# fig_tier_effect — mean score by tier for each arm (paper: \ref{fig:tier})
# ---------------------------------------------------------------------------
if (!is.null(d$tier) && any(!is.na(d$tier))) {
  tiers <- sort(unique(as.character(d$tier)))
  mc <- sapply(tiers, function(tt) mean(d$score[as.character(d$tier) == tt & d$arm == "control"], na.rm = TRUE))
  mt <- sapply(tiers, function(tt) mean(d$score[as.character(d$tier) == tt & d$arm == "treatment"], na.rm = TRUE))
  open_png("fig_tier_effect.png", w = 1500, h = 1000)
  bold_par(mar = c(4.5, 4.5, 3, 1))
  plot(seq_along(tiers), mc, type = "b", pch = 19, cex = 1.7, col = cols["control"],
       ylim = c(0, 1), xaxt = "n", lwd = 3.5,
       xlab = "Seed-size tier (small to large)", ylab = "Mean score",
       main = "Score by task-size tier and arm")
  lines(seq_along(tiers), mt, type = "b", pch = 17, cex = 1.7,
        col = cols["treatment"], lwd = 3.5)
  axis(1, at = seq_along(tiers), labels = tiers)
  legend("bottomleft", legend = c("control", "treatment (FileMark)"),
         col = cols, pch = c(19, 17), lwd = 3.5, bty = "n", cex = 1.1,
         text.font = 2, pt.cex = 1.7)
  dev.off()
}

# ---------------------------------------------------------------------------
# fig_runstatus — run-status by model, GROUPED bars (control vs treatment side
# by side within each status category), one panel per model
# (paper: \ref{fig:runstatus})
# ---------------------------------------------------------------------------
# rendered large and placed as a two-column figure* in the paper
png(file.path(plotdir, "fig_runstatus.png"), width = 2600, height = 1500,
    res = 150, pointsize = 26)
par(mfrow = c(2, 4), oma = c(0, 0, 3, 0))
bold_par(mar = c(3.2, 4.2, 3, 0.8))
for (mm in models) {
  mat <- sapply(c("control", "treatment"), function(aa) {
    sub <- d[d$model == mm & d$arm == aa, ]
    c(error = mean(sub$run_status == "error"),
      fail  = mean(sub$run_status == "runs_fail"),
      correct = mean(sub$run_status == "correct"))
  })   # 3 statuses x 2 arms
  barplot(t(mat), beside = TRUE, col = rep(cols, 3), ylim = c(0, 1.1),
          names.arg = c("error", "fail", "correct"),
          ylab = "Proportion", main = short(mm), cex.main = 1.25,
          cex.names = 1.05)
}
plot.new()
legend("left", legend = c("Control", "Treatment", "(FileMark)"),
       fill = c(cols, NA), border = c("black", "black", NA),
       bty = "n", cex = 1.0, text.font = 2)
mtext("Run status by model: control vs. treatment within each category",
      outer = TRUE, cex = 1.25, font = 2)
dev.off()

# ---------------------------------------------------------------------------
# fig_runstatus_patch — run-status by model under the exploratory
# FUNCTION-PATCH contract, T4-T6 wave only (paper: \ref{fig:runstatus_patch},
# Appendix). Reads the patch-wave CSVs directly; independent of `d`.
# ---------------------------------------------------------------------------
patch <- rbind(read.csv("results/results_local.csv",  stringsAsFactors = FALSE),
               read.csv("results/results_claude.csv", stringsAsFactors = FALSE))
patch <- patch[patch$tier %in% c("T4", "T5", "T6"), ]
png(file.path(plotdir, "fig_runstatus_patch.png"), width = 2600, height = 1500,
    res = 150, pointsize = 26)
par(mfrow = c(2, 4), oma = c(0, 0, 3, 0))
bold_par(mar = c(3.2, 4.2, 3, 0.8))
for (mm in sort(unique(patch$model))) {
  mat <- sapply(c("control", "treatment"), function(aa) {
    sub <- patch[patch$model == mm & patch$arm == aa, ]
    c(error = mean(sub$run_status == "error"),
      fail  = mean(sub$run_status == "runs_fail"),
      correct = mean(sub$run_status == "correct"))
  })
  barplot(t(mat), beside = TRUE, col = rep(cols, 3), ylim = c(0, 1.1),
          names.arg = c("error", "fail", "correct"),
          ylab = "Proportion", main = short(mm), cex.main = 1.25,
          cex.names = 1.05)
}
plot.new()
legend("left", legend = c("Control", "Treatment", "(FileMark)"),
       fill = c(cols, NA), border = c("black", "black", NA),
       bty = "n", cex = 1.0, text.font = 2)
mtext("Run status under the function-patch contract (T4-T6)",
      outer = TRUE, cex = 1.25, font = 2)
dev.off()

# ---------------------------------------------------------------------------
# fig_seed_lines + stats_seed_lines.csv — seed length by tier (paper:
# \ref{fig:seed_lines}, padding appendix). Reads tasks/*/seed.R directly;
# reports total lines, padding lines (inert "# (analysis library continues)"
# filler used to reach tier minima), and code-only lines, plus five-number
# summaries per tier. Independent of `d`.
# ---------------------------------------------------------------------------
seed_files <- list.files("tasks", pattern = "^seed\\.R$", recursive = TRUE,
                         full.names = TRUE)
seed_stats <- do.call(rbind, lapply(seed_files, function(f) {
  ln <- readLines(f, warn = FALSE)
  data.frame(task = basename(dirname(f)),
             tier = toupper(sub("^(t[0-9]).*$", "\\1", basename(dirname(f)))),
             total = length(ln),
             pad = sum(trimws(ln) == "# (analysis library continues)"),
             stringsAsFactors = FALSE)
}))
seed_stats$code <- seed_stats$total - seed_stats$pad
five <- function(x) setNames(fivenum(x), c("min", "q1", "median", "q3", "max"))
sum_rows <- do.call(rbind, lapply(sort(unique(seed_stats$tier)), function(tt) {
  s <- seed_stats[seed_stats$tier == tt, ]
  data.frame(tier = tt, n_seeds = nrow(s),
             t(five(s$total)), t(setNames(five(s$code), paste0("code_", c("min", "q1", "median", "q3", "max")))),
             pad_lines = round(mean(s$pad), 1),
             pad_pct = round(100 * mean(s$pad / s$total), 1))
}))
write.csv(sum_rows, "results/stats_seed_lines.csv", row.names = FALSE)

open_png("fig_seed_lines.png", w = 1500, h = 1000)
bold_par(mar = c(4.5, 4.5, 3, 1))
boxplot(total ~ tier, data = seed_stats, log = "y", col = "steelblue",
        xlab = "Size tier", ylab = "seed lines (log-scaled axis for display)",
        main = "Seed length by tier (6 seeds per tier)", lwd = 1.6)
dev.off()

cat("Figures written to", plotdir, "\n")
