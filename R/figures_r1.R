#!/usr/bin/env Rscript
# figures_r1.R: data figures for revision R1, drawn from committed outputs of the
# corrected analysis (base graphics). Each PNG is drawn at its printed size (300 dpi,
# 9-point base text), so text prints at 7.6 points or more. Rules checked by
# filemark_tosem/tools/check_figures.py: dot plots, keys in their own strip, horizontal
# labels, labelled reference lines, and every outcome axis labelled with the direction
# that is better (author, FileMark round 1). Writes results/plots_r1/*.png; the original
# figures in results/plots/ are kept.
#
#   Rscript R/figures_r1.R

setwd(normalizePath("."))
plotdir <- "results/plots_r1"; dir.create(plotdir, showWarnings = FALSE, recursive = TRUE)
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
# model order keeps families together: Claude, Qwen coders, Gemma, Llama
MODELS <- c("claude-opus", "claude-sonnet", "qwen3-coder:30b", "qwen2.5-coder:14b", "gemma4:26b", "gemma3:27b", "llama3.1:latest")
LABEL <- c("claude-opus" = "Claude Opus", "claude-sonnet" = "Claude Sonnet", "qwen3-coder:30b" = "qwen3-coder 30B",
           "qwen2.5-coder:14b" = "qwen2.5-coder 14B", "gemma4:26b" = "gemma4 26B", "gemma3:27b" = "gemma3 27B",
           "llama3.1:latest" = "llama3.1 8B")
LOCAL <- MODELS[3:7]; HOSTED <- MODELS[1:2]
open_fig <- function(file, w, h) png(file.path(plotdir, file), width = round(w * 300), height = round(h * 300), res = 300, pointsize = 9)
key_strip <- function(...) { par(mar = c(0, 0, 0, 0)); plot.new(); legend("center", horiz = TRUE, bty = "n", cex = 0.9, ...) }
ylab_models <- function(ms) axis(2, at = seq_along(ms), labels = LABEL[ms], las = 1, tick = FALSE, cex.axis = 0.9)
grid_v <- function(at) abline(v = at, col = "grey85", lwd = 0.8)
# direction labels under a horizontal axis: which end is better
dir_x <- function(better = c("left", "right")) {
  better <- match.arg(better); u <- par("usr")
  mtext(if (better == "left") "← better" else "← worse", side = 1, line = 3.0, at = u[1], adj = 0, cex = 0.8, col = "grey25")
  mtext(if (better == "left") "worse →" else "better →", side = 1, line = 3.0, at = u[2], adj = 1, cex = 0.8, col = "grey25")
}

# ---- 1. main experiment: output tokens and correctness per model ------------------------
l <- rd("results/clustered/r1_lenient_models.csv"); s <- rd("results/clustered/r1_strict_models.csv")
ms <- rev(MODELS); l <- l[match(ms, l$model), ]; s <- s[match(ms, s$model), ]
open_fig("fig_r1_main.png", 5.4, 3.2)
layout(matrix(c(1, 1, 2, 3), 2, byrow = TRUE), heights = c(0.13, 0.87))
key_strip(legend = c("Holm p < 0.05", "Holm p ≥ 0.05", "control", "treatment (FileMark)"),
          pch = c(19, 1, 1, 19), col = c("black", "black", "grey45", "steelblue4"), pt.cex = 1.4)
par(mar = c(4.3, 7.4, 1.6, 0.6), mgp = c(1.9, 0.6, 0))
plot(100 * l$tok_change, seq_along(ms), xlim = c(-70, 40), ylim = c(0.6, length(ms) + 0.4), yaxt = "n", type = "n",
     xlab = "Output tokens, treatment vs control (%)", ylab = "", cex.lab = 0.95, cex.axis = 0.9)
grid_v(seq(-60, 40, 20)); abline(v = 0, col = "grey40", lwd = 1.2)
text(0, length(ms) + 0.35, "no change", pos = 4, cex = 0.85, col = "grey30")
segments(100 * l$tok_ci_lo, seq_along(ms), 100 * l$tok_ci_hi, seq_along(ms), lwd = 2)
points(100 * l$tok_change, seq_along(ms), pch = ifelse(l$tok_p_signflip_holm < 0.05, 19, 1), cex = 1.4)
ylab_models(ms); dir_x("left"); mtext("(a) output tokens (95% CI)", side = 3, line = 0.3, adj = 0, cex = 0.85)
par(mar = c(4.3, 1.2, 1.6, 0.8))
plot(l$cor_ctrl, seq_along(ms), xlim = c(0, 1), ylim = c(0.6, length(ms) + 0.4), yaxt = "n", type = "n",
     xlab = "Share of runs correct (lenient scoring)", ylab = "", cex.lab = 0.95, cex.axis = 0.9)
grid_v(seq(0, 1, 0.2)); segments(l$cor_ctrl, seq_along(ms), l$cor_treat, seq_along(ms), lwd = 2, col = "grey60")
points(l$cor_ctrl, seq_along(ms), pch = 1, cex = 1.4, col = "grey45", lwd = 1.5)
points(l$cor_treat, seq_along(ms), cex = 1.4, col = "steelblue4", lwd = 1.5,
       pch = ifelse(l$cor_p_signflip_holm < 0.05 & s$cor_p_signflip_holm < 0.05, 19, 1))
dir_x("right"); mtext("(b) correctness", side = 3, line = 0.3, adj = 0, cex = 0.85)
dev.off()

# ---- 2. effect by size tier ------------------------------------------------------------
tr <- rd("results/clustered/r1_lenient_tiers.csv"); tiers <- paste0("T", 1:6)
pchs <- setNames(c(17, 2, 15, 0, 19, 1, 4), MODELS)            # family pairs: filled/open symbol
ltys <- setNames(c(1, 1, 1, 1, 2, 2, 4), MODELS)
cols <- setNames(c("black", "black", "steelblue4", "steelblue4", "darkorange3", "darkorange3", "#6a3d9a"), MODELS)
open_fig("fig_r1_tier.png", 5.4, 3.0)
layout(matrix(c(1, 1, 2, 3), 2, byrow = TRUE), heights = c(0.2, 0.8))
par(mar = c(0, 0, 0, 0)); plot.new()
legend("center", ncol = 4, bty = "n", cex = 0.85, legend = LABEL[MODELS], pch = pchs, lty = ltys, col = cols, pt.cex = 1.4, lwd = 2)
for (panel in c("tok", "cor")) {
  par(mar = c(3.2, 3.6, 1.6, 3.2), mgp = c(2.1, 0.6, 0), las = 1)
  yl <- if (panel == "tok") c(-90, 100) else c(-25, 100)
  plot(NA, xlim = c(1, 6), ylim = yl, xaxt = "n", xlab = "Size tier (Table 1)", cex.lab = 0.95, cex.axis = 0.9,
       ylab = if (panel == "tok") "Output tokens, change (%)" else "Correct runs, difference (points)")
  axis(1, at = 1:6, labels = tiers, cex.axis = 0.9)
  abline(h = 0, col = "grey40", lwd = 1.2); mtext("no\nchange", side = 4, at = 0, las = 1, line = 0.2, cex = 0.8, col = "grey30")
  # direction labels: fewer tokens and more correct runs are better
  mtext(if (panel == "tok") "↑ worse" else "↑ better", side = 4, at = yl[2] - 6, las = 1, line = 0.2, cex = 0.8, col = "grey25")
  mtext(if (panel == "tok") "↓ better" else "↓ worse", side = 4, at = yl[1] + 4, las = 1, line = 0.2, cex = 0.8, col = "grey25")
  for (m in MODELS) { x <- tr[tr$model == m, ]; x <- x[match(tiers, x$tier), ]
    y <- 100 * (if (panel == "tok") x$tok_change else x$cor_diff)
    cap <- y > yl[2] - 5; yp <- pmin(y, yl[2] - 5)   # off-scale values are capped and labelled
    lines(1:6, yp, lty = ltys[m], col = cols[m], lwd = 2); points(1:6, yp, pch = pchs[m], col = cols[m], cex = 1.4)
    for (k in which(cap)) { arrows(k, yp[k] - 18, k, yp[k], length = 0.06, col = cols[m], lwd = 2)
      text(k, yp[k] - 22, sprintf("%+.0f%%", y[k]), pos = 4, cex = 0.85, col = cols[m]) } }
  mtext(if (panel == "tok") "(a) output tokens" else "(b) correctness (lenient)", side = 3, line = 0.3, adj = 0, cex = 0.85)
}
dev.off()

# ---- 3 and 4. new arms: effects with 95% CIs ------------------------------------------------
na <- rd("results/new_arms/contrasts.csv"); de <- rd("results/new_arms/descriptive.csv")
get_eff <- function(tab, contrast, m, scope = NULL, flip = FALSE) {
  x <- tab[tab$contrast == contrast & tab$model == m, ]
  if (!is.null(scope)) x <- x[x$scope == scope, ]
  stopifnot(nrow(x) == 1)
  cor <- 100 * c(x$cor_l_diff, x$cor_l_ci_lo, x$cor_l_ci_hi)
  tok <- c(x$tok_change, x$tok_ci_lo, x$tok_ci_hi)
  if (flip) { cor <- -cor[c(1, 3, 2)]; tok <- 1 / (1 + tok[c(1, 3, 2)]) - 1 }   # reverse the contrast (b minus a)
  list(cor = cor, tok = tok)
}
# eff: list of effects, each list(label, pch, col, getter(model, scope))
effect_fig <- function(file, effs, ref_label, msg) {
  open_fig(file, 5.4, 3.4)
  layout(matrix(c(1, 1, 2, 3), 2, byrow = TRUE), heights = c(0.17, 0.83))
  par(mar = c(0, 0, 0, 0)); plot.new()
  legend("center", ncol = 2, bty = "n", cex = 0.85, legend = sapply(effs, `[[`, "label"),
         pch = sapply(effs, `[[`, "pch"), col = sapply(effs, `[[`, "col"), pt.cex = 1.4, pt.lwd = 1.5, lwd = 2)
  for (panel in c("local", "hosted")) {
    ms <- rev(if (panel == "local") LOCAL else HOSTED); y0 <- seq_along(ms)
    off <- seq(0.27, -0.27, length.out = length(effs))
    vals <- lapply(effs, function(e) lapply(ms, function(m) e$get(m, if (panel == "local") "confirmatory" else "exploratory")))
    if (panel == "local") {
      par(mar = c(4.3, 7.4, 1.6, 0.6), mgp = c(1.9, 0.6, 0))
      r <- range(unlist(lapply(vals, function(v) lapply(v, `[[`, "cor"))), 0)
      plot(NA, xlim = r + c(-5, 5), ylim = c(0.5, length(ms) + 0.5), yaxt = "n", cex.lab = 0.95, cex.axis = 0.9,
           xlab = "Correct runs, difference (points)", ylab = "")
      grid_v(pretty(r)); abline(v = 0, col = "grey40", lwd = 1.2)
      text(0, length(ms) + 0.45, "no difference", pos = if (par("usr")[2] > 0.4 * diff(par("usr")[1:2])) 4 else 2, cex = 0.8, col = "grey30")
      for (k in seq_along(effs)) for (j in seq_along(ms)) { v <- vals[[k]][[j]]$cor
        segments(v[2], y0[j] + off[k], v[3], y0[j] + off[k], col = effs[[k]]$col, lwd = 1.5)
        points(v[1], y0[j] + off[k], pch = effs[[k]]$pch, col = effs[[k]]$col, cex = 1.3, lwd = 1.5) }   # cleveland: four effects per model row; cex 1.3 keeps them apart
      ylab_models(ms); dir_x("right")
      mtext("(a) local models, confirmatory", side = 3, line = 0.3, adj = 0, cex = 0.85)
    } else {
      par(mar = c(4.3, 6.6, 1.6, 0.8), mgp = c(1.9, 0.6, 0))
      lr <- function(t) log2(1 + t)                           # log ratio axis, labelled in %
      r <- range(unlist(lapply(vals, function(v) lapply(v, function(z) lr(z$tok)))), 0)
      plot(NA, xlim = r + c(-0.2, 0.2), ylim = c(0.5, length(ms) + 0.5), yaxt = "n", xaxt = "n", cex.lab = 0.95,
           xlab = "Output tokens, change (%)", ylab = "")
      at <- c(-0.75, -0.5, 0, 1, 3); at <- at[lr(at) >= r[1] - 0.2 & lr(at) <= r[2] + 0.2]
      axis(1, at = lr(at), labels = ifelse(at == 0, "0", sprintf("%+.0f", 100 * at)), cex.axis = 0.9)
      grid_v(lr(at)); abline(v = 0, col = "grey40", lwd = 1.2)
      text(0, length(ms) + 0.45, "no difference", pos = if (par("usr")[2] > 0.4 * diff(par("usr")[1:2])) 4 else 2, cex = 0.8, col = "grey30")
      for (k in seq_along(effs)) for (j in seq_along(ms)) { v <- lr(vals[[k]][[j]]$tok)
        segments(v[2], y0[j] + off[k], v[3], y0[j] + off[k], col = effs[[k]]$col, lwd = 1.5)
        points(v[1], y0[j] + off[k], pch = effs[[k]]$pch, col = effs[[k]]$col, cex = 1.3, lwd = 1.5) }   # cleveland: four effects per model row; cex 1.3 keeps them apart
      ylab_models(ms); dir_x("left")
      mtext("(b) Claude, exploratory", side = 3, line = 0.3, adj = 0, cex = 0.85)
    }
  }
  dev.off()
}
effect_fig("fig_r1_decomp.png", ref_label = "comparison arm", effs = list(
  list(label = "format, same wording (export − list)", pch = 19, col = "steelblue4",
       get = function(m, sc) get_eff(na, "A1 format at fixed wording", m, sc)),
  list(label = "wording, same format (feedback − goal text)", pch = 1, col = "grey40",
       get = function(m, sc) get_eff(na, "A2 wording at fixed format", m, sc)),
  list(label = "quoted line only (list + quote − list)", pch = 3, col = "darkorange3",
       get = function(m, sc) get_eff(de, "fb_quote vs fb_list (quoted span only)", m)),
  list(label = "line numbers only (list + numbers − list)", pch = 4, col = "darkorange3",
       get = function(m, sc) get_eff(de, "fb_lines vs fb_list (line numbers only)", m))))
effect_fig("fig_r1_misplaced.png", ref_label = "accurate anchor", effs = list(
  list(label = "anchor 5 lines off", pch = 4, col = "firebrick", get = function(m, sc) get_eff(na, "off5 vs accurate", m, sc)),
  list(label = "anchor on the caller line", pch = 0, col = "firebrick", get = function(m, sc) get_eff(na, "caller vs accurate", m, sc)),
  list(label = "anchor on the return line", pch = 2, col = "firebrick", get = function(m, sc) get_eff(na, "symptom vs accurate", m, sc)),
  list(label = "no anchor (feedback as list)", pch = 1, col = "grey40",
       get = function(m, sc) get_eff(na, "A1 format at fixed wording", m, sc, flip = TRUE))))

# ---- 5. seed length by tier (padding appendix): boxplots, one panel per tier --------
sl <- rd("results/stats_seed_lines.csv")
open_fig("fig_r1_seed_lines.png", 5.4, 3.2)   # cleveland: descriptive (seed length), no better or worse direction
layout(matrix(c(1, 1, 1, 2:7), 3, byrow = TRUE), heights = c(0.12, 0.44, 0.44))
key_strip(legend = c("all lines", "code lines (padding removed)"), fill = c("steelblue", "darkorange"), border = "grey20")
for (i in seq_len(nrow(sl))) {
  r <- sl[i, ]
  st <- cbind(c(r$min, r$q1, r$median, r$q3, r$max), c(r$code_min, r$code_q1, r$code_median, r$code_q3, r$code_max))
  par(mar = c(1.8, 3.6, 1.4, 0.6), mgp = c(2.2, 0.6, 0), las = 1)
  yr <- range(st); pad <- max(1, 0.15 * diff(yr))
  bxp(list(stats = st, n = c(r$n_seeds, r$n_seeds), names = c("all", "code")), boxfill = c("steelblue", "darkorange"),
      ylim = c(yr[1] - pad, yr[2] + pad), cex.axis = 0.85, ylab = if (i %in% c(1, 4)) "Lines per seed" else "",
      cex.lab = 0.9, whisklty = 1, staplelwd = 1.5)
  mtext(sprintf("%s (%d seeds)", r$tier, r$n_seeds), side = 3, line = 0.2, adj = 0, cex = 0.8)
}
dev.off()

# ---- 6. hierarchical robustness check: residual diagnostics of the token models -----------
# QQ plot and residuals against fitted values for each main-experiment token model
# (R/analyze_hierarchical_freq.R; standardized conditional residuals of log(out + 1)).
qq <- rd("results/hierarchical_freq/qq_main_tokens.csv")
open_fig("fig_r1_hier_qq.png", 5.4, 6.4)   # cleveland: diagnostic plot, no better or worse direction
layout(matrix(1:16, 4, byrow = TRUE))
for (m in MODELS) {
  r <- qq[qq$model == m, ]; q <- qqnorm(r$resid, plot.it = FALSE)
  par(mar = c(2.9, 3.0, 1.5, 0.5), mgp = c(1.8, 0.5, 0), las = 1)
  plot(q$x, q$y, pch = 1, cex = 0.5, col = "grey35", xlab = "Normal quantile", ylab = "Residual", cex.lab = 0.9, cex.axis = 0.85)   # cleveland: hundreds of residuals; small symbols keep them apart
  abline(0, 1, col = "firebrick", lwd = 1.5); text(par("usr")[1], par("usr")[4], "normal line", adj = c(-0.05, 1.3), cex = 0.85, col = "firebrick")
  mtext(paste(LABEL[m], "QQ"), side = 3, line = 0.2, adj = 0, cex = 0.8)
  plot(r$fitted, r$resid, pch = 1, cex = 0.5, col = "grey35", xlab = "Fitted log tokens", ylab = "Residual", cex.lab = 0.9, cex.axis = 0.85)   # cleveland: hundreds of residuals; small symbols keep them apart
  abline(h = 0, col = "firebrick", lwd = 1.5); text(par("usr")[1], 0, "zero", adj = c(-0.1, -0.5), cex = 0.85, col = "firebrick")
  mtext("residual vs fitted", side = 3, line = 0.2, adj = 0, cex = 0.8)
}
dev.off()
cat("wrote", length(list.files(plotdir, pattern = "^fig_r1_")), "figures to", plotdir, "\n")
