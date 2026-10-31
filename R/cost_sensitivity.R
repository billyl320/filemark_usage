#!/usr/bin/env Rscript
# cost_sensitivity.R: how the hosted cost via the API depends on the tokenizer that counts the
# task prompt (revision R1, FileMark round 4, 2026-10-31; ADDED, descriptive). The API view
# prices the task prompt counted with the Qwen tokenizer (R/tokens_cost.R), while the
# provider notes that Claude 4.7 and later models use a tokenizer that produces about 30%
# more tokens for the same text (platform.claude.com/docs/en/about-claude/pricing, accessed
# 2026-10-31). This script recomputes both estimands of the cost change with the task prompt
# scaled by 1.0 (as reported), 1.3, and 1.5, at the prices of R/tokens_cost.R. A common
# price factor cancels in every percentage change, so only the prompt's weight matters.
# Point estimates only; the 1.0 rows must reproduce results/token_estimands/main.csv.
#
#   Rscript R/cost_sensitivity.R   # writes results/tokens_cost/r1_cost_tokenizer_sensitivity.csv

setwd(normalizePath("."))
x <- read.csv("results/tokens_cost/r1_runs.csv", stringsAsFactors = FALSE)
te <- read.csv("results/token_estimands/main.csv", stringsAsFactors = FALSE)
PRICE <- list("claude-opus" = c(inp = 5, out = 25), "claude-sonnet" = c(inp = 3, out = 15))   # $/Mtok, as in R/tokens_cost.R
rows <- list()
for (m in names(PRICE)) for (g in c("all", "T1-T3", "T4-T6")) for (k in c(1, 1.3, 1.5)) {
  z <- x[x$model == m & (g == "all" | x$tgroup == g), ]
  z$c <- (k * z$task_prompt_tokens * PRICE[[m]][["inp"]] + z$out_tokens * PRICE[[m]][["out"]]) / 1e6
  z$lc <- log(z$c)
  cm <- aggregate(cbind(c, lc) ~ task_id + arm, z, mean)
  w <- merge(cm[cm$arm == "control", ], cm[cm$arm == "treatment", ], by = "task_id", suffixes = c(".c", ".t"))
  typ <- exp(mean(w$lc.t - w$lc.c)) - 1; agg <- sum(w$c.t) / sum(w$c.c) - 1
  share <- mean(k * z$task_prompt_tokens * PRICE[[m]][["inp"]] / (1e6 * z$c))
  rows[[length(rows) + 1]] <- data.frame(model = m, group = g, prompt_factor = k, n_tasks = nrow(w), typ_change = typ, agg_change = agg,
                                         prompt_share_of_cost = share, stringsAsFactors = FALSE)
}
s <- do.call(rbind, rows)
ref <- te[te$quantity == "cost via API", ]
for (i in which(s$prompt_factor == 1)) { r <- ref[ref$model == s$model[i] & ref$group == s$group[i], ]
  if (abs(r$typ_change - s$typ_change[i]) > 1e-9 || abs(r$agg_change - s$agg_change[i]) > 1e-9)
    stop("factor 1.0 does not reproduce results/token_estimands/main.csv for ", s$model[i], " ", s$group[i]) }
write.csv(s, "results/tokens_cost/r1_cost_tokenizer_sensitivity.csv", row.names = FALSE)
cat("Cost via API, change with the task prompt scaled (factor 1.0 = as reported; reproduces token_estimands):\n")
for (i in seq_len(nrow(s))) with(s[i, ], cat(sprintf("  %-14s %-6s x%.1f  typical %+6.1f%%  aggregate %+6.1f%%  prompt share %.2f\n",
  model, group, prompt_factor, 100 * typ_change, 100 * agg_change, prompt_share_of_cost)))
