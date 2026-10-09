#!/usr/bin/env Rscript
# harness.R — orchestrate the experiment. Enumerates cells
# (model x task x rep x arm), calls each model, scores the result, and
# checkpoints one row per run to results/results.csv. Fully RESUMABLE: a run
# whose run_id is already present in results.csv is skipped.
#
# Usage:
#   Rscript R/harness.R --pilot                 # 3 tasks x 7 models x 2 arms = 42 runs
#   Rscript R/harness.R --full [--target N]     # reps chosen so n_tasks*reps >= N (default 100)
#   Rscript R/harness.R --models qwen3-coder:30b,claude-sonnet   # restrict models
#   Rscript R/harness.R --tasks stat_addvar_01,ml_rmse_01        # restrict tasks

args <- commandArgs(trailingOnly = TRUE)
get_opt <- function(flag, default = NULL) {
  i <- which(args == flag)
  if (length(i) && i < length(args)) return(args[i + 1L])
  default
}
has_flag <- function(flag) flag %in% args

setwd(normalizePath("."))
source("R/json_min.R")
source("R/config.R")
source("R/apply_patch.R")
source("R/run_model.R")
source("R/score.R")

mode_pilot <- has_flag("--pilot")
mode_full  <- has_flag("--full")
if (!mode_pilot && !mode_full) stop("specify --pilot or --full")

target_n <- as.numeric(get_opt("--target", "100"))
pilot_tasks_n <- as.numeric(get_opt("--pilot-tasks", "1"))  # tasks PER TIER in pilot
reps_opt  <- get_opt("--reps")            # force exact reps (overrides --target)
contract  <- get_opt("--contract", "patch")   # "patch" (main) or "editblock" (validation)
out_csv   <- get_opt("--out", RESULTS_CSV) # separate CSVs for parallel local/claude jobs
max_calls <- as.numeric(get_opt("--max-calls", "0"))  # 0 = unlimited; else stop after N new runs (batching)
# Revision R1 options (docs/REVISION_R1.md). Defaults reproduce the original harness.
num_ctx_opt <- get_opt("--num-ctx")       # Ollama num_ctx; unset = Ollama default, as originally run
if (!is.null(num_ctx_opt)) OLLAMA_NUM_CTX <- as.numeric(num_ctx_opt)
runs_dir_opt <- get_opt("--runs-dir")     # write run artifacts here (original results/runs is never touched)
if (!is.null(runs_dir_opt)) RUNS_DIR <- runs_dir_opt
run_suffix <- get_opt("--run-suffix", "") # appended to every run_id as __<suffix>
if (nzchar(run_suffix) && grepl("[^A-Za-z0-9_]", run_suffix)) stop("--run-suffix must be [A-Za-z0-9_]")
arms_opt <- get_opt("--arms")             # e.g. fb_list,ci_export (default: control,treatment)
arms_sel <- if (is.null(arms_opt)) ARMS else strsplit(arms_opt, ",", fixed = TRUE)[[1]]
if (!all(arms_sel %in% names(ARM_FILES))) stop("--arms: unknown arm(s): ",
  paste(setdiff(arms_sel, names(ARM_FILES)), collapse = ", "))

# ---- model / task selection -------------------------------------------------
models <- MODELS
sel_models <- get_opt("--models")
if (!is.null(sel_models)) {
  want <- strsplit(sel_models, ",")[[1]]
  models <- Filter(function(m) m$name %in% want || m$call_id %in% want, models)
}

manifest <- json_read_file("tasks/manifest.json")
task_ids <- vapply(manifest, function(m) m$task_id, character(1))
task_tier <- setNames(vapply(manifest, function(m) m$tier, character(1)), task_ids)
sel_tasks <- get_opt("--tasks")
if (!is.null(sel_tasks)) task_ids <- intersect(task_ids, strsplit(sel_tasks, ",")[[1]])

if (mode_pilot) {
  # cover every tier: take the first `pilot_tasks_n` tasks per tier
  set.seed(7)
  picked <- unlist(lapply(split(task_ids, task_tier[task_ids]), function(ids)
                          head(ids, pilot_tasks_n)), use.names = FALSE)
  task_ids <- picked
  reps <- 1L
} else {
  reps <- if (!is.null(reps_opt)) as.integer(reps_opt) else max(1L, ceiling(target_n / length(task_ids)))
}
cat(sprintf("Mode: %s | models: %d | tasks: %d | reps: %d | runs to consider: %d\n",
            if (mode_pilot) "pilot" else "full", length(models), length(task_ids),
            reps, length(models) * length(task_ids) * reps * length(arms_sel)))

# ---- results CSV (create header if missing) --------------------------------
dir.create(RUNS_DIR, showWarnings = FALSE, recursive = TRUE)
if (!file.exists(out_csv)) {
  writeLines(paste(RESULT_COLS, collapse = ","), out_csv)
}
done_ids <- character(0)
if (file.exists(out_csv)) {
  prev <- tryCatch(read.csv(out_csv, stringsAsFactors = FALSE), error = function(e) NULL)
  if (!is.null(prev) && nrow(prev)) done_ids <- prev$run_id
}
cat(sprintf("Output: %s | reps: %d | max-calls: %s\n", out_csv, reps,
            if (max_calls > 0) max_calls else "unlimited"))

# ---- provenance written to run_meta.json with every new run (revision R1) ---
ollama_get <- function(path) tryCatch(json_parse(paste(system2("curl",
  c("-s", "-4", "-m", "10", sub("/api/generate$", path, OLLAMA_URL)), stdout = TRUE),
  collapse = "")), error = function(e) NULL)
uses_provider <- function(p) any(vapply(models, function(m) identical(m$provider, p), logical(1)))
prov <- list(digests = list())
if (uses_provider("ollama")) {
  prov$ollama_version <- ollama_get("/api/version")$version
  for (m in ollama_get("/api/tags")$models) prov$digests[[m$name]] <- m$digest
}
if (uses_provider("claude")) prov$claude_cli_version <- tryCatch(
  paste(system2("claude", "--version", stdout = TRUE), collapse = " "), error = function(e) NULL)
cat(sprintf("Provenance: ollama %s | num_ctx %s | runs dir %s | run suffix %s%s\n",
            prov$ollama_version %||% "-",
            if (is.na(OLLAMA_NUM_CTX)) "default" else format(OLLAMA_NUM_CTX, scientific = FALSE),
            RUNS_DIR, if (nzchar(run_suffix)) run_suffix else "-",
            if (!is.null(prov$claude_cli_version)) paste0(" | claude ", prov$claude_cli_version) else ""))

# ---- single-writer lock (prevents concurrent harnesses on the same CSV) -----
lock <- paste0(out_csv, ".lock")
if (file.exists(lock)) {
  oldpid <- suppressWarnings(as.integer(readLines(lock, n = 1, warn = FALSE)))
  if (!is.na(oldpid) && dir.exists(file.path("/proc", oldpid))) {
    cat(sprintf("Another harness holds the lock for %s (PID %d) — exiting.\n", out_csv, oldpid))
    quit(save = "no", status = 0)
  }
  cat("Stale lock found (previous PID gone) — taking over.\n")
}
writeLines(as.character(Sys.getpid()), lock)
release_lock <- function() try(unlink(lock), silent = TRUE)

sanitize <- function(s) gsub("[^A-Za-z0-9]+", "_", s)

append_row <- function(row) {
  line <- paste(vapply(RESULT_COLS, function(c) {
    v <- row[[c]]
    v <- if (is.null(v) || length(v) == 0 || is.na(v)) "" else as.character(v)
    if (grepl("[,\"\n]", v)) v <- paste0("\"", gsub("\"", "\"\"", v), "\"")
    v
  }, character(1)), collapse = ",")
  cat(line, "\n", file = out_csv, append = TRUE, sep = "")
}

# ---- build ordered cell list ------------------------------------------------
# order=model (default): model,task,rep,arm  -> model-major (avoids Ollama reloads; for LOCAL).
# order=balanced: rep,task,arm,model -> early stopping still covers BOTH models &
#   all tiers (for budget-limited CLAUDE batches).
order_mode <- get_opt("--order", "model")
model_idx <- seq_along(models)
grid <- if (order_mode == "balanced") {
  expand.grid(model_i = model_idx, arm = arms_sel, tid = task_ids, rep = seq_len(reps),
              KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
} else {
  expand.grid(arm = arms_sel, rep = seq_len(reps), tid = task_ids, model_i = model_idx,
              KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
}
# reorder rows by precedence
grid <- if (order_mode == "balanced") {
  grid[order(grid$rep, match(grid$tid, task_ids), match(grid$arm, arms_sel), grid$model_i), ]
} else {
  grid[order(grid$model_i, match(grid$tid, task_ids), grid$rep, match(grid$arm, arms_sel)), ]
}

# ---- main loop --------------------------------------------------------------
total <- 0L; skipped <- 0L; consec_fail <- 0L
for (ci in seq_len(nrow(grid))) {
  model <- models[[grid$model_i[ci]]]; tid <- grid$tid[ci]
  rep <- grid$rep[ci]; arm <- grid$arm[ci]
  task_dir <- file.path("tasks", tid)
  meta <- json_read_file(file.path(task_dir, "meta.json"))

  run_id <- sprintf("%s__%s__rep%02d__%s", sanitize(model$name), tid, rep, arm)
  # non-default contracts get their own run_ids/dirs so main-run artifacts are never touched
  if (!identical(contract, "patch")) run_id <- paste0(run_id, "__", contract)
  # revision runs get their own run_ids so no original artifact is ever overwritten
  if (nzchar(run_suffix)) run_id <- paste0(run_id, "__", run_suffix)
  if (run_id %in% done_ids) { skipped <- skipped + 1L; next }
  run_dir <- file.path(RUNS_DIR, run_id)
  ts <- format(Sys.time(), "%Y-%m-%d %H:%M:%S%z")   # when this run was performed

  cm <- tryCatch(call_model(model, task_dir, arm, rep, run_dir, contract),
                 error = function(e) list(ok = FALSE, rate_limited = FALSE, candidate = NA,
                   prompt_tokens = NA, out_tokens = NA, total_tokens = NA, time_sec = NA))

  if (isTRUE(cm$rate_limited)) {
    cat(sprintf("RATE LIMIT hit on %s (%s) — stopping this job cleanly (resumable).\n",
                model$name, run_id))
    break
  }

  # Infra failure (empty/failed model call): do NOT record a row (it would be a
  # fake "error"); leave the cell undone so it re-runs later. Circuit-break after
  # a few consecutive failures (likely an undetected rate-limit or outage).
  if (!isTRUE(cm$ok)) {
    consec_fail <- consec_fail + 1L
    cat(sprintf("[skip] %-22s %-9s %-18s rep%02d -> call failed (%d consecutive)\n",
                model$name, arm, tid, rep, consec_fail))
    if (consec_fail >= 3) {
      cat("3 consecutive failed calls — stopping (likely rate-limited/unavailable; resumable).\n")
      break
    }
    next
  }
  consec_fail <- 0L

  # cm$ok TRUE: genuine execution. A patch that didn't apply is a real model failure.
  patch_failed <- identical(cm$output_mode, "patch") && isFALSE(cm$patch_ok)
  if (file.exists(cm$candidate) && !patch_failed) {
    cons <- check_constraints(cm$candidate)
    st   <- score_run_status(cm$candidate, file.path(task_dir, "validate.R"))
  } else {
    cons <- list(ok = NA, reason = "patch failed")
    st   <- list(run_status = "error", reason = paste("patch:", cm$patch_reason),
                 n_pass = 0, n_total = 0, score = 0)
  }

  append_row(list(
    run_id = run_id, timestamp = ts, model = model$name, provider = model$provider, arm = arm,
    task_id = tid, template_id = meta$template_id, task_type = meta$task_type,
    tier = meta$tier, output_mode = meta$output_mode,
    rep = rep, run_status = st$run_status, reason = st$reason,
    n_pass = st$n_pass, n_total = st$n_total, score = st$score,
    constraint_ok = cons$ok, constraint_reason = cons$reason,
    out_tokens = cm$out_tokens, prompt_tokens = cm$prompt_tokens,
    total_tokens = cm$total_tokens, time_sec = round(cm$time_sec %||% NA, 2),
    call_ok = cm$ok))
  is_local <- identical(model$provider, "ollama")
  json_write_file(list(
    run_id = run_id, timestamp = ts, model = model$name, provider = model$provider,
    model_digest = if (is_local) prov$digests[[model$call_id]] else NULL,
    ollama_version = if (is_local) prov$ollama_version else NULL,
    num_ctx = if (is_local && !is.na(OLLAMA_NUM_CTX)) OLLAMA_NUM_CTX else NULL,
    claude_cli_version = if (!is_local) prov$claude_cli_version else NULL,
    contract = contract, harness_args = paste(args, collapse = " ")),
    file.path(run_dir, "run_meta.json"))
  total <- total + 1L
  cat(sprintf("[%4d] %-22s %-9s %-18s rep%02d -> %s (out %s tok)\n",
              total, model$name, arm, tid, rep, st$run_status,
              ifelse(is.na(cm$out_tokens), "?", cm$out_tokens)))
  if (max_calls > 0 && total >= max_calls) {
    cat(sprintf("Reached --max-calls=%d for this batch — stopping (resumable).\n", max_calls))
    break
  }
}
release_lock()
cat(sprintf("Done. New runs: %d, skipped (already present): %d\n", total, skipped))
