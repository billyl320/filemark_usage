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

args <- commandArgs(trailingOnly = TRUE)
candidate <- args[1]
validate  <- args[2]
out_json  <- args[3]
tlimit    <- if (length(args) >= 4) as.numeric(args[4]) else 30

write_result <- function(status, reason) {
  reason <- gsub("[\"\n\r\t]", " ", as.character(reason)[1])
  writeLines(sprintf("{\n  \"run_status\": \"%s\",\n  \"reason\": \"%s\"\n}",
                     status, reason), out_json)
  quit(save = "no", status = 0L)
}

# Run inside the sandbox directory so any files/plots the candidate writes
# (e.g. plot.png) land there and the validator can find them.
sandbox <- dirname(normalizePath(candidate))
setwd(sandbox)

setTimeLimit(cpu = tlimit, elapsed = tlimit, transient = TRUE)

env <- new.env(parent = globalenv())

ran <- tryCatch({
  source(candidate, local = env)
  TRUE
}, error = function(e) {
  write_result("error", paste("execution error:", conditionMessage(e)))
}, warning = function(w) {
  # warnings shouldn't abort; re-run swallowing warnings
  withCallingHandlers(source(candidate, local = env),
                      warning = function(w) invokeRestart("muffleWarning"))
  TRUE
})

setTimeLimit(cpu = Inf, elapsed = Inf)  # clear limit for validation

res <- tryCatch({
  source(validate, local = TRUE)        # defines check()
  check(env)
}, error = function(e) list(pass = FALSE, reason = paste("validator error:", conditionMessage(e))))

if (isTRUE(res$pass)) write_result("correct", res$reason)
write_result("runs_fail", res$reason)
