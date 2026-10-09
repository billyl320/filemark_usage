#!/usr/bin/env Rscript
# rescore.R: re-extract, re-apply, and re-validate stored model responses
# (revision R1, docs/REVISION_R1.md Section 3). Makes no model calls and never writes
# into results/runs/: strict candidates are rebuilt and executed in a scratch
# directory; lenient artifacts go to results/runs_lenient/<run_id>/.
#
#   Rscript R/rescore.R --mode strict  --csv results/results_main_agentic.csv \
#     --out results/rescore_strict_main.csv
#   Rscript R/rescore.R --mode lenient --csv results/results_main_agentic.csv \
#     --out results/results_main_agentic_lenient.csv
#
# strict : the original rule (first fenced block, R/run_model.R extract_r_code).
#          Gate: must reproduce every committed run_status and score.
# lenient: SEARCH/REPLACE blocks parsed from the whole response (every fence and any
#          unfenced text); function patches from all fences concatenated in order;
#          full rewrites keep the first fence. No fuzzy matching. Only runs whose
#          lenient candidate differs from the strict one are re-executed.

args <- commandArgs(trailingOnly = TRUE)
get_opt <- function(flag, default = NULL) {
  i <- which(args == flag)
  if (length(i) && i < length(args)) return(args[i + 1L])
  default
}
mode     <- get_opt("--mode", "strict")
in_csv   <- get_opt("--csv", "results/results_main_agentic.csv")
out_csv  <- get_opt("--out")
runs_dir <- get_opt("--runs-dir", "results/runs")
cores    <- as.integer(get_opt("--cores", "8"))
if (!mode %in% c("strict", "lenient")) stop("--mode must be strict or lenient")
if (is.null(out_csv)) stop("--out is required")

setwd(normalizePath("."))
source("R/json_min.R"); source("R/config.R"); source("R/apply_patch.R")
source("R/run_model.R"); source("R/score.R")
suppressWarnings(library(parallel))

LENIENT_DIR <- "results/runs_lenient"
scratch <- file.path(tempdir(), "rescore")
dir.create(scratch, showWarnings = FALSE, recursive = TRUE)

# model text exactly as the harness saw it (call_ollama / call_claude)
response_text <- function(run_dir, provider) {
  raw <- paste(readLines(file.path(run_dir, "response_raw.txt"), warn = FALSE), collapse = "\n")
  p <- tryCatch(json_parse(raw), error = function(e) NULL)
  if (is.null(p)) return(NA_character_)
  txt <- if (identical(provider, "ollama")) p$response else p$result
  if (is.character(txt) && length(txt) == 1L) txt else NA_character_
}

contract_of <- function(run_id, output_mode) {
  # revision E-C contracts override the task's own output mode (docs/REVISION_EXPERIMENTS.md)
  if (grepl("__full_force", run_id, fixed = TRUE)) return("full")
  if (grepl("__editblock_force", run_id, fixed = TRUE)) return("editblock")
  if (!identical(output_mode, "patch")) "full"
  else if (grepl("__editblock", run_id, fixed = TRUE)) "editblock"
  else "patch"
}

fence_count <- function(txt) sum(grepl("^\\s*```", strsplit(txt, "\n", fixed = TRUE)[[1]]))

# contents of every fenced block, concatenated in order (pairs of fence lines)
all_fences <- function(txt) {
  lines <- strsplit(txt, "\n", fixed = TRUE)[[1]]
  f <- grep("^\\s*```", lines)
  if (length(f) < 2) return(txt)
  out <- character(0)
  for (k in seq(1, length(f) - 1, by = 2)) {
    if (f[k + 1] - 1 >= f[k] + 1) out <- c(out, lines[(f[k] + 1):(f[k + 1] - 1)])
  }
  paste(out, collapse = "\n")
}

extract <- function(txt, contract, how) {
  if (how == "strict" || contract == "full") return(extract_r_code(txt))
  if (contract == "editblock") return(txt)   # blocks anywhere; text between blocks is ignored
  all_fences(txt)                             # function patches from every fence
}

# rebuild the candidate as the harness did; returns list(lines, patch_ok, patch_reason)
build_candidate <- function(code, contract, task_id) {
  if (contract == "full") return(list(lines = code, patch_ok = NA, patch_reason = ""))
  seed <- readLines(file.path("tasks", task_id, "seed.R"), warn = FALSE)
  pr <- if (contract == "editblock") apply_editblocks(seed, code) else apply_patch(seed, code)
  if (isTRUE(pr$ok)) list(lines = pr$lines, patch_ok = TRUE, patch_reason = pr$reason)
  else list(lines = NULL, patch_ok = FALSE, patch_reason = pr$reason)
}

# execute and validate in `work_dir` (never inside results/runs)
evaluate <- function(cand, contract, task_id, work_dir) {
  dir.create(work_dir, showWarnings = FALSE, recursive = TRUE)
  if (contract != "full" && !isTRUE(cand$patch_ok)) {
    return(list(run_status = "error", reason = paste("patch:", cand$patch_reason),
                n_pass = 0, n_total = 0, score = 0, constraint_ok = NA, constraint_reason = "patch failed"))
  }
  cpath <- file.path(work_dir, "candidate.R")
  writeLines(cand$lines, cpath)
  cons <- check_constraints(cpath)
  st <- score_run_status(cpath, file.path("tasks", task_id, "validate.R"))
  c(st, list(constraint_ok = cons$ok, constraint_reason = cons$reason))
}

same_file_text <- function(path, lines) {
  if (!file.exists(path)) return(NA)
  tf <- tempfile(); on.exit(unlink(tf))
  writeLines(lines %||% "", tf)
  unname(tools::md5sum(path) == tools::md5sum(tf))
}

rescore_one <- function(row) {
  run_dir <- file.path(runs_dir, row$run_id)
  contract <- contract_of(row$run_id, row$output_mode)
  txt <- response_text(run_dir, row$provider)
  base <- list(run_id = row$run_id, mode = mode, contract = contract,
               n_fences = if (is.na(txt)) NA else fence_count(txt),
               orig_run_status = row$run_status, orig_score = row$score)
  # A call recorded as failed (call_ok FALSE: one first-day timeout, kept as an error
  # scoring zero) has no candidate to rebuild; its recorded outcome carries over.
  if (identical(toupper(as.character(row$call_ok)), "FALSE")) {
    return(c(base, list(run_status = row$run_status, reason = row$reason, n_pass = row$n_pass,
      n_total = row$n_total, score = row$score, constraint_ok = row$constraint_ok,
      constraint_reason = row$constraint_reason, patch_ok = NA,
      patch_reason = "recorded call failure (carried over)", code_matches_stored = NA,
      candidate_matches_stored = NA, differs_from_strict = FALSE)))
  }
  if (is.na(txt)) return(c(base, list(run_status = "unreadable", reason = "response not parseable",
                                      n_pass = NA, n_total = NA, score = NA, patch_ok = NA,
                                      patch_reason = "", constraint_ok = NA, constraint_reason = "",
                                      code_matches_stored = NA, candidate_matches_stored = NA,
                                      differs_from_strict = NA)))
  strict_code <- extract(txt, contract, "strict")
  strict_cand <- build_candidate(strict_code, contract, row$task_id)
  if (mode == "strict") {
    res <- evaluate(strict_cand, contract, row$task_id, file.path(scratch, row$run_id))
    unlink(file.path(scratch, row$run_id), recursive = TRUE)
    return(c(base, res, list(patch_ok = strict_cand$patch_ok, patch_reason = strict_cand$patch_reason,
      code_matches_stored = same_file_text(file.path(run_dir, "model_code.R"), strict_code),
      candidate_matches_stored = if (is.null(strict_cand$lines)) NA else
        same_file_text(file.path(run_dir, "candidate.R"), strict_cand$lines),
      differs_from_strict = FALSE)))
  }
  len_code <- extract(txt, contract, "lenient")
  len_cand <- build_candidate(len_code, contract, row$task_id)
  differs <- !identical(len_cand$patch_ok, strict_cand$patch_ok) ||
             !identical(len_cand$lines, strict_cand$lines)
  if (!differs) {
    # identical candidate: the strict outcome (= the committed one, by the gate) carries over
    return(c(base, list(run_status = row$run_status, reason = row$reason, n_pass = row$n_pass,
      n_total = row$n_total, score = row$score, constraint_ok = row$constraint_ok,
      constraint_reason = row$constraint_reason, patch_ok = strict_cand$patch_ok,
      patch_reason = strict_cand$patch_reason, code_matches_stored = NA,
      candidate_matches_stored = NA, differs_from_strict = FALSE)))
  }
  ldir <- file.path(LENIENT_DIR, row$run_id)
  dir.create(ldir, showWarnings = FALSE, recursive = TRUE)
  writeLines(len_code, file.path(ldir, "model_code_lenient.R"))
  res <- evaluate(len_cand, contract, row$task_id, ldir)
  json_write_file(c(base, res, list(patch_ok = len_cand$patch_ok, patch_reason = len_cand$patch_reason)),
                  file.path(ldir, "rescore.json"))
  c(base, res, list(patch_ok = len_cand$patch_ok, patch_reason = len_cand$patch_reason,
                    code_matches_stored = NA, candidate_matches_stored = NA, differs_from_strict = TRUE))
}

d <- read.csv(in_csv, stringsAsFactors = FALSE)
cat(sprintf("rescore %s: %d runs from %s (runs dir %s, %d cores)\n", mode, nrow(d), in_csv, runs_dir, cores))
rows <- split(d, seq_len(nrow(d)))
res <- mclapply(rows, function(r) tryCatch(rescore_one(r), error = function(e)
  list(run_id = r$run_id, mode = mode, run_status = "rescore_error", reason = conditionMessage(e))),
  mc.cores = cores, mc.preschedule = FALSE)

cols <- c("run_id", "mode", "contract", "n_fences", "orig_run_status", "orig_score", "run_status",
          "reason", "n_pass", "n_total", "score", "constraint_ok", "constraint_reason", "patch_ok",
          "patch_reason", "code_matches_stored", "candidate_matches_stored", "differs_from_strict")
tab <- do.call(rbind, lapply(res, function(x) {
  as.data.frame(lapply(setNames(cols, cols), function(k) { v <- x[[k]]
    if (is.null(v) || length(v) == 0) NA else as.character(v)[1] }), stringsAsFactors = FALSE)
}))
write.csv(tab, out_csv, row.names = FALSE)

st <- table(tab$run_status, useNA = "ifany")
cat("statuses:", paste(names(st), st, sep = "=", collapse = " "), "\n")
if (mode == "strict") {
  same_status <- tab$run_status == tab$orig_run_status
  same_score  <- abs(as.numeric(tab$score) - as.numeric(tab$orig_score)) < 1e-9
  same_status[is.na(same_status)] <- FALSE; same_score[is.na(same_score)] <- FALSE
  cat(sprintf("GATE: status reproduced %d/%d, score reproduced %d/%d; code identical %d, candidate identical %d (of %d with a candidate)\n",
              sum(same_status, na.rm = TRUE), nrow(tab), sum(same_score, na.rm = TRUE), nrow(tab),
              sum(tab$code_matches_stored == "TRUE", na.rm = TRUE),
              sum(tab$candidate_matches_stored == "TRUE", na.rm = TRUE),
              sum(!is.na(tab$candidate_matches_stored))))
  cat(if (all(same_status & same_score, na.rm = FALSE)) "GATE: PASS\n" else "GATE: FAIL (see mismatches in the output CSV)\n")
} else {
  ch <- tab$differs_from_strict == "TRUE"
  cat(sprintf("lenient: %d runs re-executed; status changed in %d\n", sum(ch, na.rm = TRUE),
              sum(tab$run_status != tab$orig_run_status, na.rm = TRUE)))
}
