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

# ---- 1. main experiment: total tokens, output tokens, hosted cost, correctness per model ----
# token and cost panels show the typical-task change (the quantity the pre-registered sign-flip
# test addresses) with its 95% cluster-bootstrap interval; the tables also give the aggregate
l <- rd("results/clustered/r1_lenient_models.csv"); s <- rd("results/clustered/r1_strict_models.csv")
te <- rd("results/token_estimands/main.csv")
ms <- rev(MODELS); l <- l[match(ms, l$model), ]; s <- s[match(ms, s$model), ]
eff_panel <- function(q, group, models, xlim, title, xlab, better, grid) {
  e <- te[te$quantity == q & te$group %in% group & te$model %in% models, ]; e <- e[order(match(e$model, models)), ]
  if (length(group) > 1) { e <- e[order(match(e$model, models), match(e$group, rev(group))), ]; lab <- paste(LABEL[e$model], e$group) } else lab <- LABEL[e$model]
  y <- seq_len(nrow(e))
  plot(100 * e$typ_change, y, xlim = xlim, ylim = c(0.6, length(y) + 0.4), yaxt = "n", type = "n", xlab = xlab, ylab = "", cex.lab = 0.95, cex.axis = 0.9)
  grid_v(grid); abline(v = 0, col = "grey40", lwd = 1.2)
  text(0, length(y) + 0.35, "no change", pos = if (par("usr")[2] > 0.4 * diff(par("usr")[1:2])) 4 else 2, cex = 0.85, col = "grey30")
  segments(100 * e$typ_lo, y, 100 * e$typ_hi, y, lwd = 2)
  points(100 * e$typ_change, y, pch = ifelse(!is.na(e$typ_p_holm) & e$typ_p_holm < 0.05, 19, 1), cex = 1.4)
  axis(2, at = y, labels = lab, las = 1, tick = FALSE, cex.axis = 0.9); dir_x(better)
  mtext(title, side = 3, line = 0.3, adj = 0, cex = 0.85)
}
open_fig("fig_r1_main.png", 5.4, 4.5)   # 4.5 in since FileMark round 5 (length pass)
layout(matrix(c(1, 1, 2, 3, 4, 5), 3, byrow = TRUE), heights = c(0.08, 0.46, 0.46))
key_strip(legend = c("Holm p < 0.05", "Holm p ≥ 0.05", "control", "treatment (FileMark)"),
          pch = c(19, 1, 1, 19), col = c("black", "black", "grey45", "steelblue4"), pt.cex = 1.4)
par(mar = c(4.3, 7.6, 1.6, 0.6), mgp = c(1.9, 0.6, 0))
eff_panel("total tokens", "all", ms, c(-30, 30), "(a) total tokens, typical task (95% CI)", "Total tokens, treatment vs control (%)", "left", seq(-30, 30, 10))
par(mar = c(4.3, 7.6, 1.6, 0.6))
eff_panel("output tokens", "all", ms, c(-70, 40), "(b) output tokens, typical task (95% CI)", "Output tokens, treatment vs control (%)", "left", seq(-60, 40, 20))
par(mar = c(4.3, 7.6, 1.6, 0.6))
eff_panel("cost via API", c("T1-T3", "T4-T6"), c("claude-sonnet", "claude-opus"), c(-60, 30), "(c) hosted cost via the API, by tier group",
          "Cost of a call, treatment vs control (%)", "left", seq(-60, 30, 15))
par(mar = c(4.3, 7.6, 1.6, 0.6))   # own label margin (round 4: the labels had printed over panel c)
plot(l$cor_ctrl, seq_along(ms), xlim = c(0, 1), ylim = c(0.6, length(ms) + 0.4), yaxt = "n", type = "n",
     xlab = "Share of runs correct (lenient scoring)", ylab = "", cex.lab = 0.95, cex.axis = 0.9)
grid_v(seq(0, 1, 0.2)); segments(l$cor_ctrl, seq_along(ms), l$cor_treat, seq_along(ms), lwd = 2, col = "grey60")
points(l$cor_ctrl, seq_along(ms), pch = 1, cex = 1.4, col = "grey45", lwd = 1.5)
points(l$cor_treat, seq_along(ms), cex = 1.4, col = "steelblue4", lwd = 1.5,
       pch = ifelse(l$cor_p_signflip_holm < 0.05 & s$cor_p_signflip_holm < 0.05, 19, 1))
axis(2, at = seq_along(ms), labels = LABEL[ms], las = 1, tick = FALSE, cex.axis = 0.9)
dir_x("right"); mtext("(d) correctness", side = 3, line = 0.3, adj = 0, cex = 0.85)
dev.off()

# ---- 2. effect by size tier (descriptive, aggregate change per tier) ---------------------
tr <- rd("results/clustered/r1_lenient_tiers.csv"); tt <- rd("results/tokens_cost/r1_tiers_total.csv"); tiers <- paste0("T", 1:6)
pchs <- setNames(c(17, 2, 15, 0, 19, 1, 4), MODELS)            # family pairs: filled/open symbol
ltys <- setNames(c(1, 1, 1, 1, 2, 2, 4), MODELS)
cols <- setNames(c("black", "black", "steelblue4", "steelblue4", "darkorange3", "darkorange3", "#6a3d9a"), MODELS)
open_fig("fig_r1_tier.png", 5.4, 4.4)   # 4.4 in since FileMark round 5 (length pass)
layout(matrix(1:4, 2, byrow = TRUE))
for (panel in c("tot", "tok", "cor")) {
  par(mar = c(3.2, 3.6, 1.6, 3.2), mgp = c(2.1, 0.6, 0), las = 1)
  yl <- switch(panel, tot = c(-40, 40), tok = c(-90, 100), cor = c(-25, 100))
  plot(NA, xlim = c(1, 6), ylim = yl, xaxt = "n", xlab = "Size tier (Table 1)", cex.lab = 0.95, cex.axis = 0.9,
       ylab = switch(panel, tot = "Total tokens, change (%)", tok = "Output tokens, change (%)", cor = "Correct runs, difference (points)"))
  axis(1, at = 1:6, labels = tiers, cex.axis = 0.9)
  abline(h = 0, col = "grey40", lwd = 1.2); mtext("no\nchange", side = 4, at = 0, las = 1, line = 0.2, cex = 0.8, col = "grey30")
  # direction labels: fewer tokens and more correct runs are better
  mtext(if (panel == "cor") "↑ better" else "↑ worse", side = 4, at = yl[2] - 0.05 * diff(yl), las = 1, line = 0.2, cex = 0.8, col = "grey25")
  mtext(if (panel == "cor") "↓ worse" else "↓ better", side = 4, at = yl[1] + 0.04 * diff(yl), las = 1, line = 0.2, cex = 0.8, col = "grey25")
  for (m in MODELS) {
    y <- if (panel == "tot") { x <- tt[tt$model == m, ]; 100 * x$total_tokens_api_change[match(tiers, x$tier)] } else {
      x <- tr[tr$model == m, ]; x <- x[match(tiers, x$tier), ]; 100 * (if (panel == "tok") x$tok_change else x$cor_diff) }
    cap <- y > yl[2] - 0.05 * diff(yl); yp <- pmin(y, yl[2] - 0.05 * diff(yl))   # off-scale values are capped and labelled
    lines(1:6, yp, lty = ltys[m], col = cols[m], lwd = 2); points(1:6, yp, pch = pchs[m], col = cols[m], cex = 1.4)
    for (k in which(cap)) { arrows(k, yp[k] - 0.1 * diff(yl), k, yp[k], length = 0.06, col = cols[m], lwd = 2)
      text(k, yp[k] - 0.12 * diff(yl), sprintf("%+.0f%%", y[k]), pos = 4, cex = 0.85, col = cols[m]) } }
  mtext(switch(panel, tot = "(a) total tokens", tok = "(b) output tokens", cor = "(c) correctness (lenient)"), side = 3, line = 0.3, adj = 0, cex = 0.85)
}
par(mar = c(0, 0, 0, 0)); plot.new()
legend("center", ncol = 2, bty = "n", cex = 0.9, legend = LABEL[MODELS], pch = pchs, lty = ltys, col = cols, pt.cex = 1.4, lwd = 2)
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
# round 5: one Okabe-Ito hue per misplaced arm (vermillion, orange, bluish green), the hues of the paper's
# anchor table (Carr and Pickle 2010: few colors, colorblind-safe, the same hue for the same arm everywhere)
effect_fig("fig_r1_misplaced.png", ref_label = "accurate anchor", effs = list(
  list(label = "anchor 5 lines off", pch = 4, col = "#D55E00", get = function(m, sc) get_eff(na, "off5 vs accurate", m, sc)),
  list(label = "anchor on the caller line", pch = 0, col = "#E69F00", get = function(m, sc) get_eff(na, "caller vs accurate", m, sc)),
  list(label = "anchor on the return line", pch = 2, col = "#009E73", get = function(m, sc) get_eff(na, "symptom vs accurate", m, sc)),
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

# ---- 6. hierarchical robustness check: residual diagnostics, one row per model -------------
# (repository outputs since FileMark round 4; the paper prints the representative model, section 8)
# three figures with the same layout (R/analyze_hierarchical_freq.R): the linear mixed model
# on the raw token scale (before), on the log scale (after; Box-Cox exponent in the row label),
# and the negative-binomial model's randomized quantile residuals
bx <- rd("results/hierarchical_freq/boxcox.csv")
diag_fig <- function(file, dat, xcol, xlab, rowlab) {
  open_fig(file, 5.4, 7.4)   # cleveland: diagnostic plot, no better or worse direction
  layout(matrix(1:14, 7, byrow = TRUE), heights = c(rep(1, 6), 1.3))
  for (i in seq_along(MODELS)) { m <- MODELS[i]; r <- dat[dat$model == m, ]; q <- qqnorm(r$resid, plot.it = FALSE); last <- i == length(MODELS)
    par(mar = c(if (last) 3.0 else 1.2, 3.4, 1.4, 0.5), mgp = c(1.7, 0.45, 0), las = 1)
    plot(q$x, q$y, pch = 1, cex = 0.4, col = "grey35", xlab = if (last) "Normal quantile" else "", ylab = "Residual", cex.lab = 0.85, cex.axis = 0.8, xaxt = if (last) "s" else "n")   # cleveland: hundreds of residuals; small symbols keep them apart
    abline(0, 1, col = "firebrick", lwd = 1.5); text(par("usr")[1], par("usr")[4], "normal line", adj = c(-0.05, 1.3), cex = 0.8, col = "firebrick")
    mtext(rowlab(m), side = 3, line = 0.15, adj = 0, cex = 0.78)
    plot(r[[xcol]], r$resid, pch = 1, cex = 0.4, col = "grey35", xlab = if (last) xlab else "", ylab = "Residual", cex.lab = 0.85, cex.axis = 0.8, xaxt = if (last) "s" else "n")   # cleveland: hundreds of residuals; small symbols keep them apart
    abline(h = 0, col = "firebrick", lwd = 1.5); text(par("usr")[1], 0, "zero", adj = c(-0.1, -0.5), cex = 0.8, col = "firebrick")
    mtext("residuals against fitted values", side = 3, line = 0.15, adj = 0, cex = 0.78) }
  dev.off()
}
diag_fig("fig_r1_hier_raw.png", rd("results/hierarchical_freq/qq_main_tokens_raw.csv"), "fitted", "Fitted output tokens", function(m) paste(LABEL[m], "QQ, raw scale"))   # cleveland: diagnostic plot for all seven models, a repository output (the paper shows Claude Sonnet, section 8); no better or worse direction
diag_fig("fig_r1_hier_qq.png", rd("results/hierarchical_freq/qq_main_tokens.csv"), "fitted", "Fitted log output tokens",   # cleveland: diagnostic plot for all seven models, a repository output (the paper shows Claude Sonnet, section 8); no better or worse direction
         function(m) sprintf("%s QQ, log scale (Box–Cox exponent %.2f)", LABEL[m], bx$lambda[bx$model == m]))
nbr <- rd("results/hierarchical_freq/nb_resid_main.csv"); names(nbr)[names(nbr) == "qresid"] <- "resid"
diag_fig("fig_r1_hier_nb.png", nbr, "fitted_log_mean", "Fitted log mean count", function(m) paste(LABEL[m], "QQ, negative-binomial quantile residuals"))   # cleveland: diagnostic plot for all seven models, a repository output (the paper shows Claude Sonnet, section 8); no better or worse direction

# ---- 7. scale of the token counts: run-level histograms, raw and log (FileMark round 4) ------
# comment 4 of round 4: one row per model; output tokens and total tokens (task prompt +
# output), each on the raw scale and as log(count + 1); control as outlined bars, treatment as
# filled bars, on common breaks per panel. Skewness of each panel: R/scale_checks.R.
runs <- rd("results/tokens_cost/r1_runs.csv")
kfmt <- function(v) ifelse(abs(v) >= 1000, paste0(signif(v / 1000, 3), "k"), format(v, trim = TRUE))
hist_pair <- function(a, b, xlab, last, logscale) {
  a <- a[is.finite(a)]; b <- b[is.finite(b)]
  br <- seq(min(a, b), max(a, b), length.out = 31)
  ha <- hist(a, breaks = br, plot = FALSE); hb <- hist(b, breaks = br, plot = FALSE)
  par(mar = c(if (last) 2.7 else 1.6, 0.5, 1.2, 0.5), mgp = c(1.5, 0.3, 0), tcl = -0.2)
  plot(NA, xlim = range(br), ylim = c(0, max(ha$counts, hb$counts)), xlab = if (last) xlab else "", ylab = "",
       yaxt = "n", xaxt = "n", bty = "n", cex.lab = 0.85)
  rect(br[-length(br)], 0, br[-1], hb$counts, col = "grey60", border = NA)
  rect(br[-length(br)], 0, br[-1], ha$counts, col = NA, border = "black", lwd = 0.6)
  at <- pretty(br, n = 4); at <- at[at >= min(br) & at <= max(br)]
  axis(1, at = at, labels = if (logscale) format(at, trim = TRUE) else kfmt(at), cex.axis = 0.8)
}
open_fig("fig_r1_scale_hist.png", 5.4, 5.8)   # cleveland: descriptive histograms for all seven models, a repository output (the paper shows Claude Sonnet, section 8); no better or worse direction
layout(rbind(rep(1, 4), matrix(2:29, 7, byrow = TRUE)), heights = c(0.32, rep(1, 6), 1.3))
par(mar = c(0, 0, 0, 0)); plot.new()
legend("center", horiz = TRUE, bty = "n", cex = 0.9, legend = c("control (outlined bars)", "treatment (filled bars)"),
       fill = c(NA, "grey60"), border = c("black", NA))
for (i in seq_along(MODELS)) { m <- MODELS[i]; z <- runs[runs$model == m, ]; last <- i == length(MODELS)
  ca <- z$arm == "control"; tr <- z$arm == "treatment"
  hist_pair(z$out_tokens[ca], z$out_tokens[tr], "Output tokens", last, FALSE)
  mtext(LABEL[m], side = 3, line = 0.15, adj = 0, cex = 0.8)
  hist_pair(log(z$out_tokens[ca] + 1), log(z$out_tokens[tr] + 1), "log(output tokens + 1)", last, TRUE)
  hist_pair(z$total_tokens_api[ca], z$total_tokens_api[tr], "Total tokens", last, FALSE)
  hist_pair(log(z$total_tokens_api[ca] + 1), log(z$total_tokens_api[tr] + 1), "log(total tokens + 1)", last, TRUE) }
dev.off()

# ---- 8. representative model for the paper: Claude Sonnet (FileMark round 4) ---------------
# the author chose one representative model: the outcome's histograms on the raw and log scales
# (section 7 draws them for all models) above the three residual diagnostics (section 6 draws
# those for all models); all other models are repository outputs
diag_rows <- function(file, m) {
  open_fig(file, 5.4, 5.0)   # cleveland: diagnostic plot, no better or worse direction
  # rows: key; output-token and total-token histograms (raw, log); three residual diagnostics (5.0 in since round 5)
  layout(rbind(c(1, 1), matrix(2:11, 5, byrow = TRUE)), heights = c(0.26, 0.75, 0.75, 1, 1, 1.08))
  par(mar = c(0, 0, 0, 0)); plot.new()
  legend("center", horiz = TRUE, bty = "n", cex = 0.9, legend = c("control (outlined bars)", "treatment (filled bars)"),
         fill = c(NA, "grey60"), border = c("black", NA))
  z <- runs[runs$model == m, ]; ca <- z$arm == "control"; tr <- z$arm == "treatment"
  hist_pair(z$out_tokens[ca], z$out_tokens[tr], "Output tokens", TRUE, FALSE)
  mtext("distribution, raw scale", side = 3, line = 0.15, adj = 0, cex = 0.8)
  hist_pair(log(z$out_tokens[ca] + 1), log(z$out_tokens[tr] + 1), "log(output tokens + 1)", TRUE, TRUE)
  mtext("distribution, log scale", side = 3, line = 0.15, adj = 0, cex = 0.8)
  hist_pair(z$total_tokens_api[ca], z$total_tokens_api[tr], "Total tokens", TRUE, FALSE)
  hist_pair(log(z$total_tokens_api[ca] + 1), log(z$total_tokens_api[tr] + 1), "log(total tokens + 1)", TRUE, TRUE)
  sets <- list(list(d = rd("results/hierarchical_freq/qq_main_tokens_raw.csv"), x = "fitted", xl = "Fitted output tokens",
                    lab = "raw-scale linear mixed model"),
               list(d = rd("results/hierarchical_freq/qq_main_tokens.csv"), x = "fitted", xl = "Fitted log output tokens",
                    lab = sprintf("log-scale linear mixed model (Box–Cox %.2f)", bx$lambda[bx$model == m])),
               list(d = nbr, x = "fitted_log_mean", xl = "Fitted log mean count", lab = "negative-binomial quantile residuals"))
  for (k in seq_along(sets)) { st <- sets[[k]]; r <- st$d[st$d$model == m, ]; q <- qqnorm(r$resid, plot.it = FALSE); last <- k == length(sets)
    par(mar = c(2.9, 3.4, 1.4, 0.5), mgp = c(1.7, 0.45, 0), las = 1)
    plot(q$x, q$y, pch = 1, cex = 0.45, col = "grey35", xlab = if (last) "Normal quantile" else "", ylab = "Residual", cex.lab = 0.85, cex.axis = 0.8)   # cleveland: hundreds of residuals; small symbols keep them apart
    abline(0, 1, col = "firebrick", lwd = 1.5); text(par("usr")[1], par("usr")[4], "normal line", adj = c(-0.05, 1.3), cex = 0.8, col = "firebrick")
    mtext(paste0("QQ: ", st$lab), side = 3, line = 0.15, adj = 0, cex = 0.8)
    plot(r[[st$x]], r$resid, pch = 1, cex = 0.45, col = "grey35", xlab = st$xl, ylab = "Residual", cex.lab = 0.85, cex.axis = 0.8)   # cleveland: hundreds of residuals; small symbols keep them apart
    abline(h = 0, col = "firebrick", lwd = 1.5); text(par("usr")[1], 0, "zero", adj = c(-0.1, -0.5), cex = 0.8, col = "firebrick")
    mtext("residuals against fitted", side = 3, line = 0.15, adj = 0, cex = 0.8) }
  dev.off()
}
diag_rows("fig_r1_hier_sonnet.png", "claude-sonnet")   # cleveland: diagnostic plot, no better or worse direction

cat("wrote", length(list.files(plotdir, pattern = "^fig_r1_")), "figures to", plotdir, "\n")
