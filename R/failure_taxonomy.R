#!/usr/bin/env Rscript
# failure_taxonomy.R: classify every failed run by mechanism (referee comment R3.2;
# revision R1), so that failing the output format can be told apart from editing
# wrongly. Reads stored responses only; no model calls.
#
#   Rscript R/failure_taxonomy.R --csv results/results_main_agentic.csv \
#     --lenient results/rescore_lenient_main.csv --tag original_main
#
# Categories, first match wins (error runs, then runs_fail runs):
#   empty answer, reasoning used the budget  no visible text and the 8,192-token cap reached
#   cut off at the token cap                 the 8,192-token cap reached
#   recorded call failure                    a first-day timeout kept as an error
#   edit blocks: full script instead         no edit markers, but the answer is a script
#   edit blocks: malformed markers           <<<<<<< / ======= / >>>>>>> present, not parseable
#   edit blocks: none (other)                no edit markers and no script
#   edit blocks: SEARCH not found/unique     blocks parsed but none applied
#   function patch: no usable functions      no definitions, unparseable, or no seed match
#   runtime error                            the applied or rewritten script fails to run
#   runs_fail: script structure broken       the validator cannot find the data object
#   runs_fail: requested changes wrong       the script runs; some checks fail
# Multi-fence answers (two or more fenced blocks) are flagged as an attribute.

args <- commandArgs(trailingOnly = TRUE)
get_opt <- function(flag, default = NULL) { i <- which(args == flag)
  if (length(i) && i < length(args)) args[i + 1L] else default }
in_csv <- get_opt("--csv", "results/results_main_agentic.csv")
len_csv <- get_opt("--lenient")
tag <- get_opt("--tag", "original_main")
runs_dirs <- strsplit(get_opt("--runs-dirs", "results/runs,results/runs_r1"), ",")[[1]]
setwd(normalizePath("."))
source("R/json_min.R")
OUT <- "results/failure_taxonomy"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)

d <- read.csv(in_csv, stringsAsFactors = FALSE)
d$scoring <- "strict"
if (!is.null(len_csv)) {
  l <- read.csv(len_csv, stringsAsFactors = FALSE); i <- match(d$run_id, l$run_id)
  dl <- d; dl$run_status <- l$run_status[i]; dl$reason <- l$reason[i]; dl$scoring <- "lenient"
  d <- rbind(d, dl)
}
f <- d[d$run_status != "correct", ]
run_path <- function(id) { for (r in runs_dirs) { p <- file.path(r, id, "response_raw.txt"); if (file.exists(p)) return(p) }; NA }
contract_of <- function(id, omode) if (grepl("__full_force", id)) "full" else if (grepl("__editblock", id)) "editblock" else
  if (identical(omode, "patch")) "patch" else "full"

text_cache <- new.env()
answer <- function(id, provider) {
  if (!is.null(text_cache[[id]])) return(text_cache[[id]])
  p <- run_path(id); txt <- ""
  if (!is.na(p)) { j <- tryCatch(json_parse(paste(readLines(p, warn = FALSE), collapse = "\n")), error = function(e) NULL)
    t <- if (identical(provider, "ollama")) j$response else j$result
    if (is.character(t) && length(t) == 1) txt <- t }
  assign(id, txt, envir = text_cache); txt
}

classify <- function(r) {
  txt <- answer(r$run_id, r$provider); con <- contract_of(r$run_id, r$output_mode)
  L <- strsplit(txt, "\n", fixed = TRUE)[[1]]
  nf <- sum(grepl("^\\s*```", L)) %/% 2
  capped <- isTRUE(r$out_tokens >= 8192)
  markers <- any(grepl("^\\s*(<{7}|={7}|>{7})", L))
  scriptish <- sum(grepl("<- function\\(", L)) >= 1 || length(L) >= 30
  cat <- if (r$run_status == "error") {
    if (grepl("model call failed", r$reason)) "recorded call failure"
    else if (capped && !nzchar(trimws(txt))) "empty answer, reasoning used the budget"
    else if (capped) "cut off at the token cap"
    else if (grepl("no parseable SEARCH/REPLACE", r$reason)) {
      if (markers) "edit blocks: malformed markers" else if (scriptish) "edit blocks: full script instead" else "edit blocks: none (other)" }
    else if (grepl("no block applied", r$reason)) "edit blocks: SEARCH not found/unique"
    else if (grepl("^patch:", r$reason)) "function patch: no usable functions"
    else "runtime error"
  } else {
    if (grepl("validator error", r$reason)) "runs_fail: script structure broken" else "runs_fail: requested changes wrong"
  }
  data.frame(run_id = r$run_id, scoring = r$scoring, model = r$model, arm = r$arm, tier = r$tier, contract = con,
             run_status = r$run_status, category = cat, multi_fence = nf >= 2, stringsAsFactors = FALSE)
}
tab <- do.call(rbind, lapply(split(f, seq_len(nrow(f))), classify))
write.csv(tab, file.path(OUT, paste0(tag, "_runs.csv")), row.names = FALSE)
tab$tgroup <- ifelse(tab$tier %in% c("T1", "T2", "T3"), "T1-T3", "T4-T6")
summ <- aggregate(run_id ~ scoring + model + tgroup + arm + category, data = tab, FUN = length)
names(summ)[names(summ) == "run_id"] <- "runs"
write.csv(summ[order(summ$scoring, summ$model, summ$tgroup, summ$arm, -summ$runs), ],
          file.path(OUT, paste0(tag, "_summary.csv")), row.names = FALSE)
s <- tab[tab$scoring == "strict", ]
cat(sprintf("failure taxonomy %s: %d failed runs (strict)\n", tag, nrow(s)))
print(table(s$category, s$tgroup))
cat("\nmulti-fence share among failures (strict), by arm:\n"); print(round(tapply(s$multi_fence, s$arm, mean), 3))
