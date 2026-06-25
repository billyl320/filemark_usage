#!/usr/bin/env Rscript
# figures.R — base graphics only (no ggplot2). Writes results/plots/*.png.

setwd(normalizePath("."))
source("R/json_min.R"); source("R/config.R"); source("R/analysis_common.R")

args <- commandArgs(trailingOnly = TRUE)
results_path <- if (length(args) >= 1) args[1] else RESULTS_CSV
plotdir <- "results/plots"
dir.create(plotdir, showWarnings = FALSE, recursive = TRUE)

d  <- load_results(results_path)
pr <- make_pairs(d)
models <- levels(droplevels(d$model))
short  <- function(m) sub("^claude-", "", m)
cols   <- c(control = "grey70", treatment = "steelblue")

# ---------------------------------------------------------------------------
# Fig 1: grouped barplot of correctness rate by model x arm, with CI bars
# ---------------------------------------------------------------------------
rate <- matrix(NA, 2, length(models), dimnames = list(c("control", "treatment"), models))
lo <- hi <- rate
for (mm in models) for (aa in c("control", "treatment")) {
  sub <- d[d$model == mm & d$arm == aa, ]
  x <- sum(sub$correct); n <- nrow(sub)
  rate[aa, mm] <- if (n) x / n else NA
  ci <- prop_ci(x, n); lo[aa, mm] <- ci[1]; hi[aa, mm] <- ci[2]
}
png(file.path(plotdir, "fig_correctness.png"), width = 1500, height = 950, res = 150)
par(mar = c(7, 4.5, 3, 1))
bp <- barplot(rate, beside = TRUE, col = cols, ylim = c(0, 1),
              names.arg = short(models), las = 2, ylab = "Correctness rate",
              main = "Correctness by model and arm", legend.text = TRUE,
              args.legend = list(x = "topright", bty = "n"))
arrows(bp, lo, bp, hi, angle = 90, code = 3, length = 0.03, col = "black")
dev.off()

# ---------------------------------------------------------------------------
# Fig 2: token usage boxplots by arm, per model (smaller = better)
# ---------------------------------------------------------------------------
png(file.path(plotdir, "fig_tokens.png"), width = 1500, height = 1000, res = 150)
nm <- length(models)
par(mfrow = c(ceiling(nm / 3), 3), mar = c(3, 4, 2.5, 1), oma = c(0, 0, 2, 0))
for (mm in models) {
  sub <- d[d$model == mm & is.finite(d$total_tokens), ]
  if (nrow(sub)) {
    boxplot(total_tokens ~ arm, data = sub, col = cols, main = short(mm),
            xlab = "", ylab = "total tokens", cex.main = 0.95)
  } else plot.new()
}
mtext("Token usage by arm (lower is better)", outer = TRUE, cex = 1.1)
dev.off()

# ---------------------------------------------------------------------------
# Fig 3: interaction plot of arm x model on correctness
# ---------------------------------------------------------------------------
png(file.path(plotdir, "fig_interaction.png"), width = 1400, height = 950, res = 150)
par(mar = c(4, 4.5, 3, 8))
agg <- aggregate(correct ~ arm + model, data = d, FUN = mean)
interaction.plot(agg$arm, agg$model, agg$correct, type = "b", pch = 19,
                 xlab = "Arm", ylab = "Mean correctness", trace.label = "model",
                 main = "Arm x model interaction (correctness)", legend = FALSE)
legend("right", legend = short(levels(droplevels(d$model))), lty = 1, pch = 19,
       col = seq_along(models), bty = "n", xpd = TRUE, inset = -0.28, cex = 0.8)
dev.off()

# ---------------------------------------------------------------------------
# Fig 4: forest plot of per-model risk differences (treatment - control)
# ---------------------------------------------------------------------------
rd <- lapply(models, function(mm) {
  sub <- pr[pr$model == mm, ]
  n <- nrow(sub); diff <- mean(sub$correct_t) - mean(sub$correct_c)
  se <- sqrt((mean(sub$correct_c) * (1 - mean(sub$correct_c)) +
              mean(sub$correct_t) * (1 - mean(sub$correct_t))) / n)
  c(diff = diff, lo = diff - 1.96 * se, hi = diff + 1.96 * se)
})
rd <- do.call(rbind, rd); rownames(rd) <- models
png(file.path(plotdir, "fig_forest.png"), width = 1300, height = 900, res = 150)
par(mar = c(4.5, 9, 3, 2))
yy <- seq_len(nrow(rd))
plot(rd[, "diff"], yy, xlim = range(c(rd), 0, na.rm = TRUE), yaxt = "n", pch = 19,
     xlab = "Risk difference (treatment - control)", ylab = "",
     main = "FileMark effect on correctness by model")
abline(v = 0, lty = 2, col = "grey50")
segments(rd[, "lo"], yy, rd[, "hi"], yy)
axis(2, at = yy, labels = short(models), las = 2)
dev.off()

# ---------------------------------------------------------------------------
# Fig 4b: effect-vs-tier — mean score by tier for each arm (the headline)
# ---------------------------------------------------------------------------
if (!is.null(d$tier) && any(!is.na(d$tier))) {
  tiers <- sort(unique(as.character(d$tier)))
  mc <- sapply(tiers, function(tt) mean(d$score[as.character(d$tier) == tt & d$arm == "control"], na.rm = TRUE))
  mt <- sapply(tiers, function(tt) mean(d$score[as.character(d$tier) == tt & d$arm == "treatment"], na.rm = TRUE))
  png(file.path(plotdir, "fig_tier_effect.png"), width = 1400, height = 950, res = 150)
  par(mar = c(4.5, 4.5, 3, 1))
  plot(seq_along(tiers), mc, type = "b", pch = 19, col = cols["control"], ylim = c(0, 1),
       xaxt = "n", xlab = "Seed-size tier (small -> large)", ylab = "Mean score",
       main = "FileMark effect on score across task-size tiers", lwd = 2)
  lines(seq_along(tiers), mt, type = "b", pch = 17, col = cols["treatment"], lwd = 2)
  axis(1, at = seq_along(tiers), labels = tiers)
  legend("bottomleft", legend = c("control", "treatment (FileMark)"),
         col = cols, pch = c(19, 17), lwd = 2, bty = "n")
  dev.off()
}

# ---------------------------------------------------------------------------
# Fig 5: stacked run-status proportions by model x arm
# ---------------------------------------------------------------------------
png(file.path(plotdir, "fig_runstatus.png"), width = 1600, height = 950, res = 150)
par(mar = c(8, 4.5, 3, 8))
labs <- character(0); mat <- matrix(0, 3, 0)
rownames_ <- c("error", "runs_fail", "correct")
for (mm in models) for (aa in c("control", "treatment")) {
  sub <- d[d$model == mm & d$arm == aa, ]
  v <- c(error = mean(sub$run_status == "error"),
         runs_fail = mean(sub$run_status == "runs_fail"),
         correct = mean(sub$run_status == "correct"))
  mat <- cbind(mat, v); labs <- c(labs, paste0(short(mm), "\n", substr(aa, 1, 4)))
}
sc <- c(error = "firebrick", runs_fail = "gold", correct = "forestgreen")
barplot(mat, col = sc, names.arg = labs, las = 2, ylab = "Proportion",
        main = "Run-status composition by model and arm", cex.names = 0.6)
legend("right", legend = rownames_, fill = sc, bty = "n", xpd = TRUE, inset = -0.13)
dev.off()

cat("Figures written to", plotdir, "\n")
