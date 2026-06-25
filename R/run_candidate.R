#!/usr/bin/env Rscript
# run_candidate.R — execute one candidate R script in an isolated sandbox and
# apply its task validator. Invoked as a child process (so a crash/hang in the
# candidate cannot take down the harness).
#
# Usage:
#   Rscript run_candidate.R <candidate.R> <validate.R> <out.json> [time_limit_s]
#
# Writes JSON: { "run_status": "error"|"runs_fail"|"correct", "reason": "..." }
# run_status semantics:
#   error      candidate threw / failed to execute
#   runs_fail  candidate ran but validator check() returned pass = FALSE
#   correct    candidate ran and validator check() returned pass = TRUE

`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a

args <- commandArgs(trailingOnly = TRUE)
# Resolve all paths to absolute BEFORE we change the working directory.
candidate <- normalizePath(args[1], mustWork = TRUE)
validate  <- normalizePath(args[2], mustWork = TRUE)
out_json  <- args[3]
if (!grepl("^(/|[A-Za-z]:)", out_json)) out_json <- file.path(getwd(), out_json)
tlimit    <- if (length(args) >= 4) as.numeric(args[4]) else 30

write_result <- function(status, reason, n_pass = 0L, n_total = 0L, score = 0) {
  reason <- gsub("[\"\n\r\t]", " ", as.character(reason)[1])
  writeLines(sprintf(paste0("{\n  \"run_status\": \"%s\",\n  \"reason\": \"%s\",\n",
                            "  \"n_pass\": %d,\n  \"n_total\": %d,\n  \"score\": %s\n}"),
                     status, reason, as.integer(n_pass), as.integer(n_total),
                     format(round(score, 4), nsmall = 0)), out_json)
  quit(save = "no", status = 0L)
}

# Run inside the sandbox directory so any files/plots the candidate writes
# (e.g. plot.png) land there and the validator can find them.
setwd(dirname(candidate))

setTimeLimit(cpu = tlimit, elapsed = tlimit, transient = TRUE)

env <- new.env(parent = globalenv())

tryCatch(
  withCallingHandlers(
    source(candidate, local = env),
    warning = function(w) invokeRestart("muffleWarning")
  ),
  error = function(e) write_result("error", paste("execution error:", conditionMessage(e)))
)

setTimeLimit(cpu = Inf, elapsed = Inf)  # clear limit for validation

# Validators define check(env) returning:
#   list(pass, reason, n_pass, n_total)   (partial-credit aware)
res <- tryCatch({
  source(validate, local = TRUE)
  check(env)
}, error = function(e) list(pass = FALSE,
     reason = paste("validator error:", conditionMessage(e)), n_pass = 0L, n_total = 0L))

n_total <- res$n_total %||% 0L
n_pass  <- res$n_pass  %||% 0L
score   <- if (is.null(n_total) || n_total == 0) 0 else n_pass / n_total

if (isTRUE(res$pass)) write_result("correct",   res$reason, n_pass, n_total, score)
write_result("runs_fail", res$reason, n_pass, n_total, score)
