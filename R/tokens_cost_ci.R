#!/usr/bin/env Rscript
# tokens_cost_ci.R: intervals and Holm-adjusted tests for the token, cost, and time contrasts
# of the main experiment, by model and tier group (revision R1, FileMark round 2,
# 2026-10-23: the paper's Table 5 now follows Table 4's format and includes the local
# models). Reads the stored per-run table (results/tokens_cost/r1_runs.csv, written by
# R/tokens_cost.R) and leaves every earlier output unchanged.
#
# Per model x tier group (18 tasks): change = ratio of the arms' task means summed over
# tasks, minus one (as in R/analyze_clustered.R); 95% cluster-bootstrap interval resampling
# tasks within tiers; two-sided exact sign-flip test on the task-level log ratios; Holm
# within each measure and tier group across the models that have the measure (cost: the two
# hosted models). Output tokens are taken from the primary analysis
# (results/clustered/r1_lenient_groups.csv) so that the paper reports one interval per
# quantity.
#
#   Rscript R/tokens_cost_ci.R      # writes results/tokens_cost/r1_contrasts_ci.csv

setwd(normalizePath("."))
set.seed(20261023)
B <- 10000
x <- read.csv("results/tokens_cost/r1_runs.csv", stringsAsFactors = FALSE)
vars <- c("total_tokens_as_run", "cost_cli", "cost_api", "time_sec")
cells <- aggregate(x[, vars], by = list(model = x$model, task_id = x$task_id, tier = x$tier, tgroup = x$tgroup, arm = x$arm),
                   FUN = function(v) mean(v, na.rm = TRUE))
w <- merge(cells[cells$arm == "control", ], cells[cells$arm == "treatment", ], by = c("model", "task_id", "tier", "tgroup"), suffixes = c(".c", ".t"))
signflip_p <- function(v) { v <- v[!is.na(v)]; n <- length(v); if (!n || all(v == 0)) return(NA_real_)
  s <- as.matrix(expand.grid(rep(list(c(-1, 1)), n))); mean(abs(s %*% v / n) >= abs(mean(v)) - 1e-12) }
boot_ci <- function(a, b, tier) { by_tier <- split(seq_along(a), tier)
  v <- replicate(B, { ix <- unlist(lapply(by_tier, function(i) i[sample.int(length(i), length(i), TRUE)])); sum(b[ix]) / sum(a[ix]) - 1 })
  unname(quantile(v, c(.025, .975))) }
con <- do.call(rbind, lapply(split(w, list(w$model, w$tgroup), drop = TRUE), function(z) {
  out <- data.frame(model = z$model[1], tgroup = z$tgroup[1], n_tasks = nrow(z))
  for (v in vars) {
    a <- z[[paste0(v, ".c")]]; b <- z[[paste0(v, ".t")]]; ok <- !is.na(a) & !is.na(b) & a > 0 & b > 0
    out[[paste0(v, "_control")]] <- if (any(ok)) mean(a[ok]) else NA
    out[[paste0(v, "_treatment")]] <- if (any(ok)) mean(b[ok]) else NA
    out[[paste0(v, "_change")]] <- if (any(ok)) sum(b[ok]) / sum(a[ok]) - 1 else NA
    ci <- if (sum(ok) == nrow(z)) boot_ci(a, b, z$tier) else c(NA, NA)
    out[[paste0(v, "_ci_lo")]] <- ci[1]; out[[paste0(v, "_ci_hi")]] <- ci[2]
    out[[paste0(v, "_p")]] <- if (any(ok)) signflip_p(log(b[ok]) - log(a[ok])) else NA
  }
  out }))
holm <- function(p) { o <- rep(NA_real_, length(p)); ok <- !is.na(p); o[ok] <- p.adjust(p[ok], "holm"); o }
for (v in vars) con[[paste0(v, "_p_holm")]] <- ave(con[[paste0(v, "_p")]], con$tgroup, FUN = holm)
gr <- read.csv("results/clustered/r1_lenient_groups.csv", stringsAsFactors = FALSE)
i <- match(paste(con$model, con$tgroup), paste(gr$model, gr$set))
con$out_tokens_change <- gr$tok_change[i]; con$out_tokens_ci_lo <- gr$tok_ci_lo[i]; con$out_tokens_ci_hi <- gr$tok_ci_hi[i]
con$out_tokens_p <- gr$tok_p_signflip[i]; con$out_tokens_p_holm <- gr$tok_p_signflip_holm[i]
MODELS <- c("claude-opus", "claude-sonnet", "qwen3-coder:30b", "qwen2.5-coder:14b", "gemma4:26b", "llama3.1:latest", "gemma3:27b")

# ---- FileMark round 3 (2026-10-28): total tokens (task prompt + output, the API accounting) as
# the primary efficiency outcome, per tier group and over all 36 tasks; the other measures
# over all 36 tasks too. Computed after the block above, on its own random stream, so that
# every column written before this date stays byte-identical.
# The sign-flip p-values of this block test the log of the task means; the paper reports the
# typical-task tests on the task means of the run-level logs from R/token_estimands.R instead,
# so the p columns here are kept for the record only and are not cited.
set.seed(20261028); pc <- function(v) sprintf("%+.1f", 100 * v)
signflip_p36 <- function(v) { v <- v[!is.na(v)]; n <- length(v); if (!n || all(v == 0)) return(NA_real_)
  if (n <= 20) return(signflip_p(v))
  s <- matrix(sample(c(-1, 1), n * 1e5, TRUE), ncol = n); (sum(abs(s %*% v / n) >= abs(mean(v)) - 1e-12) + 1) / (1e5 + 1) }
vars2 <- c("total_tokens_api", vars)
cells2 <- aggregate(x[, vars2], by = list(model = x$model, task_id = x$task_id, tier = x$tier, tgroup = x$tgroup, arm = x$arm),
                    FUN = function(v) mean(v, na.rm = TRUE))
w2 <- merge(cells2[cells2$arm == "control", ], cells2[cells2$arm == "treatment", ], by = c("model", "task_id", "tier", "tgroup"), suffixes = c(".c", ".t"))
one <- function(z, vv) { out <- data.frame(model = z$model[1], tgroup = if (length(unique(z$tgroup)) == 1) z$tgroup[1] else "all", n_tasks = nrow(z))
  for (v in vv) {
    a <- z[[paste0(v, ".c")]]; b <- z[[paste0(v, ".t")]]; ok <- !is.na(a) & !is.na(b) & a > 0 & b > 0
    out[[paste0(v, "_control")]] <- if (any(ok)) mean(a[ok]) else NA
    out[[paste0(v, "_treatment")]] <- if (any(ok)) mean(b[ok]) else NA
    out[[paste0(v, "_change")]] <- if (any(ok)) sum(b[ok]) / sum(a[ok]) - 1 else NA
    ci <- if (sum(ok) == nrow(z)) boot_ci(a, b, z$tier) else c(NA, NA)
    out[[paste0(v, "_ci_lo")]] <- ci[1]; out[[paste0(v, "_ci_hi")]] <- ci[2]
    out[[paste0(v, "_p")]] <- if (any(ok)) signflip_p36(log(b[ok]) - log(a[ok])) else NA
  }
  out }
grp2 <- do.call(rbind, lapply(split(w2, list(w2$model, w2$tgroup), drop = TRUE), one, vv = "total_tokens_api"))
grp2$total_tokens_api_p_holm <- ave(grp2$total_tokens_api_p, grp2$tgroup, FUN = holm)
i2 <- match(paste(con$model, con$tgroup), paste(grp2$model, grp2$tgroup))
for (k in grep("^total_tokens_api_", names(grp2), value = TRUE)) con[[k]] <- grp2[[k]][i2]
all36 <- do.call(rbind, lapply(split(w2, w2$model), one, vv = vars2))
for (v in vars2) all36[[paste0(v, "_p_holm")]] <- holm(all36[[paste0(v, "_p")]])
ml <- read.csv("results/clustered/r1_lenient_models.csv", stringsAsFactors = FALSE)
i3 <- match(all36$model, ml$model)
all36$out_tokens_change <- ml$tok_change[i3]; all36$out_tokens_ci_lo <- ml$tok_ci_lo[i3]; all36$out_tokens_ci_hi <- ml$tok_ci_hi[i3]
all36$out_tokens_p <- ml$tok_p_signflip[i3]; all36$out_tokens_p_holm <- ml$tok_p_signflip_holm[i3]
con <- rbind(con, all36[, names(con)])
con <- con[order(match(con$model, MODELS), match(con$tgroup, c("all", "T1-T3", "T4-T6"))), ]
write.csv(con, "results/tokens_cost/r1_contrasts_ci.csv", row.names = FALSE)

# per-tier descriptive totals (six tasks per cell): ratio of the arms' task means, no test
tiers <- do.call(rbind, lapply(split(w2, list(w2$model, w2$tier), drop = TRUE), function(z) {
  r <- function(v) sum(z[[paste0(v, ".t")]]) / sum(z[[paste0(v, ".c")]]) - 1
  data.frame(model = z$model[1], tier = z$tier[1], n_tasks = nrow(z), total_tokens_api_change = r("total_tokens_api"),
             out_tokens_change = sum(x$out_tokens[x$model == z$model[1] & x$tier == z$tier[1] & x$arm == "treatment"], na.rm = TRUE) /
                                 sum(x$out_tokens[x$model == z$model[1] & x$tier == z$tier[1] & x$arm == "control"], na.rm = TRUE) - 1) }))
tiers <- tiers[order(match(tiers$model, MODELS), tiers$tier), ]
write.csv(tiers, "results/tokens_cost/r1_tiers_total.csv", row.names = FALSE)
cat("all-task total tokens (task prompt + output):\n")
for (k in which(con$tgroup == "all")) with(con[k, ], cat(sprintf("  %-18s %s (%s, %s) p %.2g pH %.2g | cost api %s pH %.2g\n", model,
  pc(total_tokens_api_change), pc(total_tokens_api_ci_lo), pc(total_tokens_api_ci_hi), total_tokens_api_p, total_tokens_api_p_holm, pc(cost_api_change), cost_api_p_holm)))
pc <- function(v) sprintf("%+.1f", 100 * v)
for (k in seq_len(nrow(con))) with(con[k, ], cat(sprintf("%-18s %s out %s (%s, %s) pH %.2g | total %s (%s, %s) pH %.2g | cost %s pH %.2g | api %s pH %.2g | sec %.1f -> %.1f\n",
  model, tgroup, pc(out_tokens_change), pc(out_tokens_ci_lo), pc(out_tokens_ci_hi), out_tokens_p_holm,
  pc(total_tokens_as_run_change), pc(total_tokens_as_run_ci_lo), pc(total_tokens_as_run_ci_hi), total_tokens_as_run_p_holm,
  pc(cost_cli_change), cost_cli_p_holm, pc(cost_api_change), cost_api_p_holm, time_sec_control, time_sec_treatment)))
