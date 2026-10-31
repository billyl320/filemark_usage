#!/usr/bin/env Rscript
# tokens_cost.R: input, output, and total tokens, and cost, per run (referee comments
# R2.1 and R1.7; revision R1). Reads only stored records; no model calls.
#
#   Rscript R/tokens_cost.R --csv results/results_main_agentic.csv \
#     --lenient results/rescore_lenient_main.csv --tag original
#
# Hosted (Claude Code CLI) runs: every token class from the main model's usage record
# (uncached input, 1-hour cache writes, cache reads, output), the CLI-reported cost of
# the call, the cost of the auxiliary side call the CLI makes to another model, the
# visible result length, durations, and turns. Local (Ollama) runs: prompt and output
# token counts (output includes any hidden reasoning), durations, visible response
# length, and the full prompt length recovered from the stored context array.
#
# Two cost views for hosted models:
#   as run       the CLI-reported total_cost_usd (includes Claude Code's own context,
#                prompt caching, and the side call)
#   API direct   task prompt tokens x input price + output tokens x output price, as
#                if the same prompt were sent straight to the API without caching or
#                CLI context. Task prompt tokens come from a proxy tokenizer (the Qwen
#                tokenizer, via qwen3-coder's stored context arrays, which hold the
#                full prompt even when the input was truncated); prompts are identical
#                across models, so one count serves every model.
# Prices are backed out of the CLI cost records by least squares (exact fit):
#   claude-opus-4-8: input 5, cache write (1 h) 10, cache read 0.5, output 25 $/Mtok
#   claude-sonnet-5: input 3, cache write (1 h) 6,  cache read 0.3, output 15 $/Mtok
# Note (FileMark round 4, 2026-10-31): the provider's pricing page lists Opus 4.8 at exactly these
# prices and Sonnet 5 at 2, 4, 0.2, and 10 $/Mtok (its launch price, made standard; the planned
# 3/15 never took effect). The CLI priced Sonnet at 1.5 times list for every token class; a common
# factor cancels in every percentage change, so the analysis keeps the CLI's prices.

args <- commandArgs(trailingOnly = TRUE)
get_opt <- function(flag, default = NULL) { i <- which(args == flag)
  if (length(i) && i < length(args)) args[i + 1L] else default }
in_csv <- get_opt("--csv", "results/results_main_agentic.csv")
len_csv <- get_opt("--lenient")
tag <- get_opt("--tag", "original")
runs_dirs <- strsplit(get_opt("--runs-dirs", "results/runs,results/runs_r1"), ",")[[1]]
setwd(normalizePath("."))
OUT <- "results/tokens_cost"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
set.seed(20261009)

PRICE <- list("claude-opus" = c(inp = 5, cw = 10, cr = 0.5, out = 25) / 1e6,
              "claude-sonnet" = c(inp = 3, cw = 6, cr = 0.3, out = 15) / 1e6)
MODEL_ID <- c("claude-opus" = "claude-opus-4-8", "claude-sonnet" = "claude-sonnet-5")

d <- read.csv(in_csv, stringsAsFactors = FALSE)
d$correct <- as.integer(d$run_status == "correct")
if (!is.null(len_csv)) { l <- read.csv(len_csv, stringsAsFactors = FALSE)
  d$correct_lenient <- as.integer(l$run_status[match(d$run_id, l$run_id)] == "correct") } else d$correct_lenient <- d$correct
d$tgroup <- ifelse(d$tier %in% c("T1", "T2", "T3"), "T1-T3", "T4-T6")

run_path <- function(id) { for (r in runs_dirs) { f <- file.path(r, id, "response_raw.txt"); if (file.exists(f)) return(f) }; NA }
num <- function(j, pat) { m <- regmatches(j, regexpr(pat, j, perl = TRUE)); if (length(m)) as.numeric(sub(".*:", "", m)) else NA_real_ }
ctx_len <- function(j) { m <- regmatches(j, regexpr("\"context\":\\[[0-9,]*\\]", j))
  if (length(m)) length(strsplit(sub("^\"context\":\\[", "", sub("\\]$", "", m)), ",")[[1]]) else NA_real_ }
str_len <- function(j, key) { m <- regmatches(j, regexpr(sprintf("\"%s\":\"(\\\\.|[^\"\\\\])*\"", key), j, perl = TRUE))
  if (length(m)) nchar(m) - nchar(key) - 5 else NA_real_ }   # escaped length, approximate

per_run <- do.call(rbind, lapply(seq_len(nrow(d)), function(i) {
  r <- d[i, ]; f <- run_path(r$run_id); j <- if (is.na(f)) "" else paste(readLines(f, warn = FALSE), collapse = "")
  if (r$provider == "ollama") {
    data.frame(run_id = r$run_id, prompt_tokens_reported = r$prompt_tokens, full_prompt_tokens = ctx_len(j) - num(j, "\"eval_count\":[0-9]+"),
               out_tokens = r$out_tokens, visible_chars = str_len(j, "response"),
               gen_sec = num(j, "\"eval_duration\":[0-9]+") / 1e9, prefill_sec = num(j, "\"prompt_eval_duration\":[0-9]+") / 1e9,
               inp = NA, cw = NA, cr = NA, cost_main = NA, cost_aux = NA, cost_cli = NA, api_sec = NA, turns = NA)
  } else {
    mid <- MODEL_ID[[r$model]]
    blk <- regmatches(j, regexpr(sprintf("\"%s\":\\{[^}]*\\}", mid), j))
    allcost <- as.numeric(sub(".*:", "", regmatches(j, gregexpr("\"costUSD\":[0-9.eE+-]+", j))[[1]]))
    cm <- if (length(blk)) num(blk, "\"costUSD\":[0-9.eE+-]+") else NA
    data.frame(run_id = r$run_id, prompt_tokens_reported = r$prompt_tokens, full_prompt_tokens = NA,
               out_tokens = r$out_tokens, visible_chars = str_len(j, "result"), gen_sec = NA, prefill_sec = NA,
               inp = num(blk, "\"inputTokens\":[0-9]+"), cw = num(blk, "\"cacheCreationInputTokens\":[0-9]+"),
               cr = num(blk, "\"cacheReadInputTokens\":[0-9]+"), cost_main = cm, cost_aux = sum(allcost) - cm,
               cost_cli = num(j, "\"total_cost_usd\":[0-9.eE+-]+"), api_sec = num(j, "\"duration_api_ms\":[0-9]+") / 1000,
               turns = num(j, "\"num_turns\":[0-9]+"))
  }
}))
x <- cbind(d[, c("run_id", "model", "provider", "arm", "task_id", "tier", "tgroup", "rep", "correct", "correct_lenient", "time_sec")],
           per_run[, -1])

# proxy task-prompt tokens: qwen3-coder's full prompt length for the same (task, arm, contract)
x$pkey <- sub("__rep[0-9]+__", "__", sub("^[a-z0-9_]+?__(t[1-6]_)", "\\1", sub("__ctx32k$", "", x$run_id), perl = TRUE))   # task__arm[__contract]
q <- x[x$model == "qwen3-coder:30b" & !is.na(x$full_prompt_tokens), c("pkey", "full_prompt_tokens")]
proxy <- tapply(q$full_prompt_tokens, q$pkey, median)
x$task_prompt_tokens <- unname(proxy[x$pkey])
hosted <- x$provider != "ollama"
x$cost_api <- NA_real_
for (m in names(PRICE)) { k <- x$model == m
  x$cost_api[k] <- x$task_prompt_tokens[k] * PRICE[[m]]["inp"] + x$out_tokens[k] * PRICE[[m]]["out"] }
x$input_as_run <- ifelse(hosted, x$inp + x$cw + x$cr, ifelse(is.na(x$full_prompt_tokens), x$prompt_tokens_reported, x$full_prompt_tokens))
x$total_tokens_as_run <- x$input_as_run + x$out_tokens
x$total_tokens_api <- x$task_prompt_tokens + x$out_tokens
write.csv(x, file.path(OUT, paste0(tag, "_runs.csv")), row.names = FALSE)

# summaries per model x arm x tier group
vars <- c("task_prompt_tokens", "input_as_run", "inp", "cw", "cr", "out_tokens", "visible_chars", "total_tokens_as_run",
          "total_tokens_api", "cost_cli", "cost_main", "cost_aux", "cost_api", "api_sec", "gen_sec", "time_sec", "correct", "correct_lenient")
summ <- aggregate(x[, vars], by = list(model = x$model, arm = x$arm, tgroup = x$tgroup), FUN = function(v) mean(v, na.rm = TRUE))
summ$cost_cli_per_correct <- summ$cost_cli / summ$correct
summ$cost_cli_per_correct_lenient <- summ$cost_cli / summ$correct_lenient
summ$cost_api_per_correct_lenient <- summ$cost_api / summ$correct_lenient
write.csv(summ[order(summ$model, summ$tgroup, summ$arm), ], file.path(OUT, paste0(tag, "_summary.csv")), row.names = FALSE)

# treatment vs control per model x tier group, at the task level
signflip_p <- function(v) { v <- v[!is.na(v)]; n <- length(v); if (!n || all(v == 0)) return(NA)
  s <- if (n <= 20) as.matrix(expand.grid(rep(list(c(-1, 1)), n))) else matrix(sample(c(-1, 1), n * 1e5, TRUE), ncol = n)
  mean(abs(s %*% v / n) >= abs(mean(v)) - 1e-12) }
cells <- aggregate(x[, c("total_tokens_as_run", "total_tokens_api", "cost_cli", "cost_api", "input_as_run", "task_prompt_tokens")],
                   by = list(model = x$model, task_id = x$task_id, tgroup = x$tgroup, arm = x$arm), FUN = function(v) mean(v, na.rm = TRUE))
w <- merge(cells[cells$arm == "control", ], cells[cells$arm == "treatment", ], by = c("model", "task_id", "tgroup"), suffixes = c(".c", ".t"))
con <- do.call(rbind, lapply(split(w, list(w$model, w$tgroup), drop = TRUE), function(z) {
  out <- data.frame(model = z$model[1], tgroup = z$tgroup[1], n_tasks = nrow(z))
  for (v in c("task_prompt_tokens", "input_as_run", "total_tokens_as_run", "total_tokens_api", "cost_cli", "cost_api")) {
    a <- z[[paste0(v, ".c")]]; b <- z[[paste0(v, ".t")]]; ok <- !is.na(a) & !is.na(b) & a > 0 & b > 0
    out[[paste0(v, "_change")]] <- if (any(ok)) sum(b[ok]) / sum(a[ok]) - 1 else NA
    out[[paste0(v, "_p_signflip")]] <- if (any(ok)) signflip_p(log(b[ok]) - log(a[ok])) else NA
  }
  out }))
write.csv(con[order(con$model, con$tgroup), ], file.path(OUT, paste0(tag, "_contrasts.csv")), row.names = FALSE)

cat(sprintf("tokens_cost %s: %d runs\n", tag, nrow(x)))
h <- con[con$model %in% names(PRICE), ]
for (i in seq_len(nrow(h))) with(h[i, ], cat(sprintf(
  "  %-14s %s: task prompt %+5.1f%% | total tokens as run %+5.1f%%, API %+5.1f%% | cost as run %+5.1f%% (p %.2g), API direct %+5.1f%% (p %.2g)\n",
  model, tgroup, 100 * task_prompt_tokens_change, 100 * total_tokens_as_run_change, 100 * total_tokens_api_change,
  100 * cost_cli_change, cost_cli_p_signflip, 100 * cost_api_change, cost_api_p_signflip)))
