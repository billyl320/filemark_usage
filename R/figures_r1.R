#!/usr/bin/env Rscript
# figures_r1.R: data figures for revision R1, drawn from committed outputs of the
# corrected analysis (base graphics). Each PNG is drawn at its printed size (300 dpi,
# 9-point base text), so text prints at 7.6 points or more. Cleveland's rules as checked
# by filemark_tosem/tools/check_figures.py: dot plots, keys in their own strip,
# horizontal labels, labelled reference lines. Writes results/plots_r1/*.png; the
# original figures in results/plots/ are kept.
#
#   Rscript R/figures_r1.R

setwd(normalizePath("."))
plotdir <- "results/plots_r1"; dir.create(plotdir, showWarnings = FALSE, recursive = TRUE)
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
MODELS <- c("claude-opus", "claude-sonnet", "qwen3-coder:30b", "qwen2.5-coder:14b", "gemma4:26b", "llama3.1:latest", "gemma3:27b")
LABEL <- c("claude-opus" = "Claude Opus", "claude-sonnet" = "Claude Sonnet", "qwen3-coder:30b" = "qwen3-coder 30B",
           "qwen2.5-coder:14b" = "qwen2.5-coder 14B", "gemma4:26b" = "gemma4 26B", "llama3.1:latest" = "llama3.1 8B",
           "gemma3:27b" = "gemma3 27B")
LOCAL <- MODELS[3:7]; HOSTED <- MODELS[1:2]
open_fig <- function(file, w, h) png(file.path(plotdir, file), width = round(w * 300), height = round(h * 300), res = 300, pointsize = 9)
key_strip <- function(...) { par(mar = c(0, 0, 0, 0)); plot.new(); legend("center", horiz = TRUE, bty = "n", cex = 0.9, ...) }
ylab_models <- function(ms) axis(2, at = seq_along(ms), labels = LABEL[ms], las = 1, tick = FALSE, cex.axis = 0.9)
grid_v <- function(at) abline(v = at, col = "grey85", lwd = 0.8)

# ---- 1. main design: output tokens and correctness per model -------------------
l <- rd("results/clustered/r1_lenient_models.csv"); s <- rd("results/clustered/r1_strict_models.csv")
ms <- rev(MODELS); l <- l[match(ms, l$model), ]; s <- s[match(ms, s$model), ]
open_fig("fig_r1_main.png", 5.4, 2.9)
layout(matrix(c(1, 1, 2, 3), 2, byrow = TRUE), heights = c(0.13, 0.87))
key_strip(legend = c("Holm p < 0.05", "not significant", "control", "treatment (FileMark)"),
          pch = c(19, 1, 1, 19), col = c("black", "black", "grey45", "steelblue4"), pt.cex = 1.4)
par(mar = c(3.2, 7.4, 1.6, 0.6), mgp = c(2, 0.6, 0))
plot(100 * l$tok_change, seq_along(ms), xlim = c(-70, 40), ylim = c(0.6, length(ms) + 0.4), yaxt = "n", type = "n",
     xlab = "Output tokens, treatment vs control (%)", ylab = "", cex.lab = 0.95, cex.axis = 0.9)
grid_v(seq(-60, 40, 20)); abline(v = 0, col = "grey40", lwd = 1.2)
text(0, length(ms) + 0.35, "no change", pos = 4, cex = 0.85, col = "grey30")
segments(100 * l$tok_ci_lo, seq_along(ms), 100 * l$tok_ci_hi, seq_along(ms), lwd = 2)
points(100 * l$tok_change, seq_along(ms), pch = ifelse(l$tok_p_signflip_holm < 0.05, 19, 1), cex = 1.4)
ylab_models(ms); mtext("(a) output tokens (95% CI)", side = 3, line = 0.3, adj = 0, cex = 0.85)
par(mar = c(3.2, 1.2, 1.6, 0.8))
plot(l$cor_ctrl, seq_along(ms), xlim = c(0, 1), ylim = c(0.6, length(ms) + 0.4), yaxt = "n", type = "n",
     xlab = "Share of runs correct (lenient scoring)", ylab = "", cex.lab = 0.95, cex.axis = 0.9)
grid_v(seq(0, 1, 0.2)); segments(l$cor_ctrl, seq_along(ms), l$cor_treat, seq_along(ms), lwd = 2, col = "grey60")
points(l$cor_ctrl, seq_along(ms), pch = 1, cex = 1.4, col = "grey45", lwd = 1.5)
points(l$cor_treat, seq_along(ms), cex = 1.4, col = "steelblue4", lwd = 1.5,
       pch = ifelse(l$cor_p_signflip_holm < 0.05 & s$cor_p_signflip_holm < 0.05, 19, 1))
mtext("(b) correctness", side = 3, line = 0.3, adj = 0, cex = 0.85)
dev.off()

# ---- 2. effect by size tier ------------------------------------------------------
tr <- rd("results/clustered/r1_lenient_tiers.csv"); tiers <- paste0("T", 1:6)
pchs <- setNames(c(17, 2, 15, 0, 19, 1, 4), MODELS); ltys <- setNames(c(1, 1, 1, 1, 2, 2, 2), MODELS)
cols <- setNames(c("black", "black", "steelblue4", "steelblue4", "darkorange3", "darkorange3", "darkorange3"), MODELS)
open_fig("fig_r1_tier.png", 5.4, 3.0)
layout(matrix(c(1, 1, 2, 3), 2, byrow = TRUE), heights = c(0.2, 0.8))
par(mar = c(0, 0, 0, 0)); plot.new()
legend("center", ncol = 4, bty = "n", cex = 0.85, legend = LABEL[MODELS], pch = pchs, lty = ltys, col = cols, pt.cex = 1.4, lwd = 2)
for (panel in c("tok", "cor")) {
  par(mar = c(3.2, 3.6, 1.6, 3.0), mgp = c(2.1, 0.6, 0), las = 1)
  yl <- if (panel == "tok") c(-90, 100) else c(-10, 100)
  plot(NA, xlim = c(1, 6), ylim = yl, xaxt = "n", xlab = "Size tier (Table 1)", cex.lab = 0.95, cex.axis = 0.9,
       ylab = if (panel == "tok") "Output tokens, change (%)" else "Correct runs, difference (points)")
  axis(1, at = 1:6, labels = tiers, cex.axis = 0.9)
  abline(h = 0, col = "grey40", lwd = 1.2); mtext("no\nchange", side = 4, at = 0, las = 1, line = 0.2, cex = 0.8, col = "grey30")
  for (m in MODELS) { x <- tr[tr$model == m, ]; x <- x[match(tiers, x$tier), ]
    y <- 100 * (if (panel == "tok") x$tok_change else x$cor_diff)
    cap <- y > yl[2] - 5; yp <- pmin(y, yl[2] - 5)   # off-scale values are capped and labelled
    lines(1:6, yp, lty = ltys[m], col = cols[m], lwd = 2); points(1:6, yp, pch = pchs[m], col = cols[m], cex = 1.4)
    for (k in which(cap)) { arrows(k, yp[k] - 18, k, yp[k], length = 0.06, col = cols[m], lwd = 2)
      text(k, yp[k] - 22, sprintf("%+.0f%%", y[k]), pos = 4, cex = 0.85, col = cols[m]) } }
  mtext(if (panel == "tok") "(a) output tokens" else "(b) correctness (lenient)", side = 3, line = 0.3, adj = 0, cex = 0.85)
}
dev.off()

# ---- 3 and 4. new arms: arm means per model ----------------------------------------
cl <- rd("results/new_arms/cells.csv"); cl <- cl[cl$tier %in% c("T4", "T5", "T6"), ]
arm_means <- function(conds) do.call(rbind, lapply(MODELS, function(m) do.call(rbind, lapply(conds, function(cn) {
  x <- cl[cl$model == m & cl$cond == paste0(cn, "@editblock"), ]
  data.frame(model = m, cond = cn, n = nrow(x), cor = mean(x$cor_l), tok = exp(mean(x$ltok)) - 1) }))))
arm_fig <- function(file, conds, labels, pch, col, ttl) {
  a <- arm_means(conds)
  open_fig(file, 5.4, 3.0)
  layout(matrix(c(1, 1, 2, 3), 2, byrow = TRUE), heights = c(0.17, 0.83))
  par(mar = c(0, 0, 0, 0)); plot.new()
  legend("center", ncol = ceiling(length(conds) / 2), bty = "n", cex = 0.85, legend = labels, pch = pch, col = col, pt.cex = 1.4, pt.lwd = 1.5)
  for (panel in c("local", "hosted")) {
    ms <- rev(if (panel == "local") LOCAL else HOSTED); y0 <- seq_along(ms)
    off <- seq(-0.27, 0.27, length.out = length(conds))
    if (panel == "local") {
      par(mar = c(3.2, 7.4, 1.6, 0.6), mgp = c(2, 0.6, 0))
      plot(NA, xlim = c(0, 1), ylim = c(0.5, length(ms) + 0.5), yaxt = "n", xlab = "Share of runs correct (lenient)",
           ylab = "", cex.lab = 0.95, cex.axis = 0.9); grid_v(seq(0, 1, 0.2))
    } else {
      par(mar = c(3.2, 6.6, 1.6, 0.8), mgp = c(2, 0.6, 0))
      rng <- range(a$tok[a$model %in% HOSTED]) * c(0.8, 1.25)
      plot(NA, xlim = rng, log = "x", ylim = c(0.5, length(ms) + 0.5), yaxt = "n", xlab = "Output tokens per call (geometric mean)",
           ylab = "", cex.lab = 0.95, cex.axis = 0.9)
    }
    for (k in seq_along(conds)) { x <- a[a$cond == conds[k], ]; x <- x[match(ms, x$model), ]
      points(if (panel == "local") x$cor else x$tok, y0 + off[k], pch = pch[k], col = col[k], cex = 1.4, lwd = 1.5) }
    ylab_models(ms)
    mtext(if (panel == "local") paste("(a) local models, confirmatory,", ttl) else "(b) Claude, exploratory",
          side = 3, line = 0.3, adj = 0, cex = 0.85)
  }
  dev.off()
}
arm_fig("fig_r1_decomp.png", c("control", "fb_list", "ci_export", "fb_lines", "fb_quote", "treatment"),
        c("control (goal list)", "feedback as list", "control text, export", "list + line numbers", "list + quoted line", "treatment (export)"),
        c(1, 2, 0, 4, 3, 19), c("grey45", "darkorange3", "grey20", "darkorange3", "darkorange3", "steelblue4"), "T4-T6")
arm_fig("fig_r1_misplaced.png", c("treatment", "off5", "caller", "symptom", "fb_list"),
        c("accurate anchor", "anchor 5 lines off", "anchor on caller", "anchor on return line", "no anchor (list)"),
        c(19, 4, 0, 2, 1), c("steelblue4", "firebrick", "firebrick", "firebrick", "grey45"), "T4-T6")
cat("wrote", length(list.files(plotdir, pattern = "^fig_r1_")), "figures to", plotdir, "\n")

# ---- 5. seed length by tier (padding appendix) ---------------------------------
sl <- rd("results/stats_seed_lines.csv"); xs <- seq_len(nrow(sl))
open_fig("fig_r1_seed_lines.png", 3.4, 2.5)
layout(matrix(1:2, 2), heights = c(0.17, 0.83))
key_strip(legend = c("total lines", "code lines"), pch = c(19, 1), col = c("steelblue4", "darkorange3"), pt.cex = 1.4, pt.lwd = 1.5)
par(mar = c(3.2, 3.9, 0.4, 0.6), mgp = c(2.2, 0.6, 0), las = 1)
plot(NA, xlim = c(0.6, nrow(sl) + 0.4), ylim = c(3, 1500), log = "y", xaxt = "n", xlab = "Size tier",
     ylab = "Lines per seed", cex.lab = 0.95, cex.axis = 0.9)
axis(1, at = xs, labels = sl$tier, cex.axis = 0.9)
segments(xs - 0.12, sl$min, xs - 0.12, sl$max, lwd = 2, col = "steelblue4")
points(xs - 0.12, sl$median, pch = 19, cex = 1.4, col = "steelblue4")
segments(xs + 0.12, sl$code_min, xs + 0.12, sl$code_max, lwd = 2, col = "darkorange3")
points(xs + 0.12, sl$code_median, pch = 1, cex = 1.4, col = "darkorange3", lwd = 1.5)
dev.off()
