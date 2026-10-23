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
con <- con[order(match(con$model, c("claude-opus", "claude-sonnet", "qwen3-coder:30b", "qwen2.5-coder:14b", "gemma4:26b", "llama3.1:latest", "gemma3:27b")), con$tgroup), ]
write.csv(con, "results/tokens_cost/r1_contrasts_ci.csv", row.names = FALSE)
pc <- function(v) sprintf("%+.1f", 100 * v)
for (k in seq_len(nrow(con))) with(con[k, ], cat(sprintf("%-18s %s out %s (%s, %s) pH %.2g | total %s (%s, %s) pH %.2g | cost %s pH %.2g | api %s pH %.2g | sec %.1f -> %.1f\n",
  model, tgroup, pc(out_tokens_change), pc(out_tokens_ci_lo), pc(out_tokens_ci_hi), out_tokens_p_holm,
  pc(total_tokens_as_run_change), pc(total_tokens_as_run_ci_lo), pc(total_tokens_as_run_ci_hi), total_tokens_as_run_p_holm,
  pc(cost_cli_change), cost_cli_p_holm, pc(cost_api_change), cost_api_p_holm, time_sec_control, time_sec_treatment)))
