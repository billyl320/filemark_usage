#!/usr/bin/env Rscript
# token_estimands.R: two estimands for every token, cost, and time contrast (revision R1,
# FileMark round 3, 2026-10-28; author decision: report both side by side).
#
#   typical task: exp(mean over tasks of [mean log value in the treatment runs of the task
#     minus mean log value in its control runs]) - 1, the back-transformed mean of the
#     task-level differences in mean log value, exactly the quantity the pre-registered
#     sign-flip test addresses (log(count + 1) for tokens, as pre-registered; log(value) for
#     cost and seconds). Interval: cluster bootstrap of that mean difference (tasks resampled
#     within tiers). Test: the pre-registered two-sided sign-flip test on the task-level
#     differences (exact for n <= 20, 100,000 random sign patterns for n = 36; for output
#     tokens the p-values are those of the pre-registered outputs).
#   aggregate: the ratio of the arms' totals over the tasks (sum of the treatment task means
#     over the sum of the control task means) - 1, the workload accounting. Interval: the
#     cluster bootstrap of that ratio. Test: a permutation test that swaps the two arms within
#     tasks (all 2^n patterns for n <= 20, 100,000 random patterns for n = 36) with the
#     statistic |log of the ratio of totals|; ADDED in round 3, not pre-registered.
#
# The two estimands differ when the effect reverses between small and large files, as it does
# for total tokens over all 36 tasks. Holm runs across models within each group and quantity,
# separately per estimand; for the new arms within each experiment and scope.
#
#   Rscript R/token_estimands.R
# Writes results/token_estimands/{main,new_arms}.csv and report.txt.

setwd(normalizePath("."))
OUT <- "results/token_estimands"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
set.seed(20261028)
B <- 10000; NPERM <- 100000
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
MODELS <- c("claude-opus", "claude-sonnet", "qwen3-coder:30b", "qwen2.5-coder:14b", "gemma4:26b", "llama3.1:latest", "gemma3:27b")
holm <- function(p) { o <- rep(NA_real_, length(p)); ok <- !is.na(p); o[ok] <- p.adjust(p[ok], "holm"); o }

perm_agg_p <- function(a, b) {                      # arms swapped within tasks; statistic |log(sum b / sum a)|
  n <- length(a); obs <- abs(log(sum(b) / sum(a)))
  if (n <= 20) { s <- as.matrix(expand.grid(rep(list(c(0, 1)), n)))
    tb <- s %*% b + (1 - s) %*% a; ta <- s %*% a + (1 - s) %*% b
    return(mean(abs(log(tb / ta)) >= obs - 1e-12)) }
  s <- matrix(sample(c(0, 1), n * NPERM, TRUE), ncol = n)
  tb <- s %*% b + (1 - s) %*% a; ta <- s %*% a + (1 - s) %*% b
  (sum(abs(log(tb / ta)) >= obs - 1e-12) + 1) / (NPERM + 1) }
boot <- function(a, b, tier, stat) { by_tier <- split(seq_along(a), tier)
  v <- replicate(B, { ix <- unlist(lapply(by_tier, function(i) i[sample.int(length(i), length(i), TRUE)])); stat(a[ix], b[ix]) })
  unname(quantile(v, c(.025, .975))) }
agg <- function(a, b) sum(b) / sum(a) - 1
signflip_p <- function(v) { n <- length(v); if (!n || all(v == 0)) return(NA_real_); obs <- abs(mean(v))
  if (n <= 20) { s <- as.matrix(expand.grid(rep(list(c(-1, 1)), n))); return(mean(abs(s %*% v / n) >= obs - 1e-12)) }
  s <- matrix(sample(c(-1, 1), n * NPERM, TRUE), ncol = n); (sum(abs(s %*% v / n) >= obs - 1e-12) + 1) / (NPERM + 1) }
# a, b: task means of the raw value (control, treatment); la, lb: task means of the log value
both <- function(a, b, la, lb, tier) { ok <- !is.na(a) & !is.na(b) & a > 0 & b > 0; a <- a[ok]; b <- b[ok]; la <- la[ok]; lb <- lb[ok]; tier <- tier[ok]
  if (!length(a)) return(list(n = 0, typ = NA, typ_lo = NA, typ_hi = NA, typ_p = NA, agg = NA, agg_lo = NA, agg_hi = NA, agg_p = NA, up = NA, down = NA))
  dl <- lb - la
  gc <- boot(dl, dl, tier, function(u, v) exp(mean(u)) - 1); ac <- boot(a, b, tier, agg)
  list(n = length(a), typ = exp(mean(dl)) - 1, typ_lo = gc[1], typ_hi = gc[2], typ_p = signflip_p(dl), agg = agg(a, b), agg_lo = ac[1], agg_hi = ac[2],
       agg_p = perm_agg_p(a, b), up = sum(dl > 0), down = sum(dl < 0)) }

# ---- main experiment: output tokens, total tokens, cost, seconds; all tasks and tier groups
x <- rd("results/tokens_cost/r1_runs.csv")
Q <- c(out_tokens = "output tokens", total_tokens_api = "total tokens", cost_api = "cost via API", cost_cli = "cost as run", time_sec = "seconds per call")
for (q in names(Q)) x[[paste0("l_", q)]] <- if (q %in% c("out_tokens", "total_tokens_api")) log(x[[q]] + 1) else log(x[[q]])
cells <- aggregate(x[, c(names(Q), paste0("l_", names(Q)))], by = list(model = x$model, task_id = x$task_id, tier = x$tier, tgroup = x$tgroup, arm = x$arm), FUN = function(v) mean(v, na.rm = TRUE))
w <- merge(cells[cells$arm == "control", ], cells[cells$arm == "treatment", ], by = c("model", "task_id", "tier", "tgroup"), suffixes = c(".c", ".t"))
ml <- rd("results/clustered/r1_lenient_models.csv"); gl <- rd("results/clustered/r1_lenient_groups.csv")   # pre-registered output-token tests
rows <- list()
for (m in MODELS) for (g in c("all", "T1-T3", "T4-T6")) {
  z <- w[w$model == m & (g == "all" | w$tgroup == g), ]
  for (q in names(Q)) { r <- both(z[[paste0(q, ".c")]], z[[paste0(q, ".t")]], z[[paste0("l_", q, ".c")]], z[[paste0("l_", q, ".t")]], z$tier)
    typ_p <- r$typ_p; typ_p_holm <- NA
    if (q == "out_tokens") { pre <- if (g == "all") ml[ml$model == m, ] else gl[gl$model == m & gl$set == g, ]
      if (abs(pre$tok_geo_change - r$typ) > 1e-9 || abs(pre$tok_change - r$agg) > 1e-9) stop("pre-registered mismatch ", m, " ", g)
      typ_p <- pre$tok_p_signflip; typ_p_holm <- pre$tok_p_signflip_holm }
    rows[[length(rows) + 1]] <- data.frame(model = m, group = g, quantity = Q[[q]], n_tasks = r$n, typ_change = r$typ, typ_lo = r$typ_lo, typ_hi = r$typ_hi,
      typ_p = typ_p, typ_p_holm = typ_p_holm, agg_change = r$agg, agg_lo = r$agg_lo, agg_hi = r$agg_hi,
      agg_p = r$agg_p, tasks_up = r$up, tasks_down = r$down, stringsAsFactors = FALSE) } }
main <- do.call(rbind, rows)
k <- main$quantity != "output tokens"
main$typ_p_holm[k] <- ave(main$typ_p[k], main$group[k], main$quantity[k], FUN = holm)
main$agg_p_holm <- ave(main$agg_p, main$group, main$quantity, FUN = holm)
chk <- rd("results/tokens_cost/r1_contrasts_ci.csv")
for (i in seq_len(nrow(main))) {      # the aggregate change must equal the figure already reported
  t <- chk[chk$model == main$model[i] & chk$tgroup == main$group[i], ]; q <- names(Q)[Q == main$quantity[i]]
  ref <- t[[paste0(q, "_change")]]
  if (!is.na(ref) && !is.na(main$agg_change[i]) && abs(ref - main$agg_change[i]) > 1e-9) stop("aggregate mismatch ", main$model[i], " ", main$group[i], " ", q) }
write.csv(main, file.path(OUT, "main.csv"), row.names = FALSE)

# ---- new arms: output tokens of every contrast (local confirmatory, Claude exploratory) ----
cl <- rd("results/new_arms/cells.csv"); con <- rd("results/new_arms/contrasts.csv"); con <- con[con$scope %in% c("confirmatory", "exploratory"), ]
rows <- list()
for (i in seq_len(nrow(con))) { k <- con[i, ]
  za <- cl[cl$model == k$model & cl$cond == k$a, ]; zb <- cl[cl$model == k$model & cl$cond == k$b, ]
  z <- merge(zb[, c("task_id", "tier", "out_tokens", "ltok")], za[, c("task_id", "out_tokens", "ltok")], by = "task_id", suffixes = c(".b", ".a"))
  r <- both(z$out_tokens.b, z$out_tokens.a, z$ltok.b, z$ltok.a, z$tier)
  if (abs(r$typ - k$tok_change) > 1e-9 || abs(r$agg - k$tok_ratio_of_means) > 1e-9) stop("new-arm mismatch ", k$contrast, " ", k$model)
  rows[[length(rows) + 1]] <- data.frame(experiment = k$experiment, contrast = k$contrast, model = k$model, scope = k$scope, n_tasks = r$n,
    typ_change = r$typ, typ_lo = k$tok_ci_lo, typ_hi = k$tok_ci_hi, typ_p = k$tok_p, typ_p_holm = k$tok_p_holm,
    agg_change = r$agg, agg_lo = r$agg_lo, agg_hi = r$agg_hi, agg_p = r$agg_p, tasks_up = r$up, tasks_down = r$down, stringsAsFactors = FALSE) }
na <- do.call(rbind, rows)
na$agg_p_holm <- NA; cf <- na$scope == "confirmatory"
na$agg_p_holm[cf] <- ave(na$agg_p[cf], na$experiment[cf], FUN = holm)
write.csv(na, file.path(OUT, "new_arms.csv"), row.names = FALSE)

pc <- function(v) sprintf("%+.1f", 100 * v)
dis <- main[!is.na(main$typ_p_holm) & !is.na(main$agg_p_holm) & ((main$typ_p_holm < 0.05) != (main$agg_p_holm < 0.05) | sign(main$typ_change) != sign(main$agg_change)), ]
rep_lines <- c(sprintf("Token estimands (%s): main experiment %d contrasts, new arms %d contrasts", format(Sys.time(), "%Y-%m-%d %H:%M"), nrow(main), nrow(na)),
  "Main experiment, all tasks (typical task | aggregate):",
  capture.output(for (i in which(main$group == "all")) with(main[i, ], cat(sprintf("  %-18s %-16s typ %s (%s, %s) pH %.2g | agg %s (%s, %s) pH %.2g\n", model, quantity,
    pc(typ_change), pc(typ_lo), pc(typ_hi), typ_p_holm, pc(agg_change), pc(agg_lo), pc(agg_hi), agg_p_holm)))),
  "Main experiment: contrasts whose two estimands differ in sign or in Holm decision:",
  capture.output(print(dis[, c("model", "group", "quantity", "typ_change", "typ_p_holm", "agg_change", "agg_p_holm")], row.names = FALSE, digits = 3)))
writeLines(rep_lines, file.path(OUT, "report.txt")); cat(rep_lines, sep = "\n")
