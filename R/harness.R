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
  reps <- max(1L, ceiling(target_n / length(task_ids)))
}
cat(sprintf("Mode: %s | models: %d | tasks: %d | reps: %d | runs to consider: %d\n",
            if (mode_pilot) "pilot" else "full", length(models), length(task_ids),
            reps, length(models) * length(task_ids) * reps * length(ARMS)))

# ---- results.csv (create header if missing) --------------------------------
dir.create(RUNS_DIR, showWarnings = FALSE, recursive = TRUE)
if (!file.exists(RESULTS_CSV)) {
  writeLines(paste(RESULT_COLS, collapse = ","), RESULTS_CSV)
}
done_ids <- character(0)
if (file.exists(RESULTS_CSV)) {
  prev <- tryCatch(read.csv(RESULTS_CSV, stringsAsFactors = FALSE), error = function(e) NULL)
  if (!is.null(prev) && nrow(prev)) done_ids <- prev$run_id
}

sanitize <- function(s) gsub("[^A-Za-z0-9]+", "_", s)

append_row <- function(row) {
  line <- paste(vapply(RESULT_COLS, function(c) {
    v <- row[[c]]
    v <- if (is.null(v) || length(v) == 0 || is.na(v)) "" else as.character(v)
    if (grepl("[,\"\n]", v)) v <- paste0("\"", gsub("\"", "\"\"", v), "\"")
    v
  }, character(1)), collapse = ",")
  cat(line, "\n", file = RESULTS_CSV, append = TRUE, sep = "")
}

# ---- main loop --------------------------------------------------------------
meta_by_id <- setNames(manifest, task_ids[match(vapply(manifest, function(m) m$task_id, character(1)), task_ids)])
total <- 0L; skipped <- 0L
for (model in models) {
  for (tid in task_ids) {
    task_dir <- file.path("tasks", tid)
    meta <- json_read_file(file.path(task_dir, "meta.json"))
    for (rep in seq_len(reps)) {
      for (arm in ARMS) {
        run_id <- sprintf("%s__%s__rep%02d__%s", sanitize(model$name), tid, rep, arm)
        if (run_id %in% done_ids) { skipped <- skipped + 1L; next }
        run_dir <- file.path(RUNS_DIR, run_id)

        cm <- tryCatch(call_model(model, task_dir, arm, rep, run_dir),
                       error = function(e) list(ok = FALSE, candidate = NA,
                         prompt_tokens = NA, out_tokens = NA, total_tokens = NA, time_sec = NA))

        patch_failed <- identical(cm$output_mode, "patch") && isFALSE(cm$patch_ok)
        if (isTRUE(cm$ok) && file.exists(cm$candidate) && !patch_failed) {
          cons <- check_constraints(cm$candidate)
          st   <- score_run_status(cm$candidate, file.path(task_dir, "validate.R"))
        } else if (patch_failed) {
          cons <- list(ok = NA, reason = "patch failed")
          st   <- list(run_status = "error", reason = paste("patch:", cm$patch_reason),
                       n_pass = 0, n_total = 0, score = 0)
        } else {
          cons <- list(ok = NA, reason = "model call failed")
          st   <- list(run_status = "error", reason = "model call failed",
                       n_pass = 0, n_total = 0, score = 0)
        }

        append_row(list(
          run_id = run_id, model = model$name, provider = model$provider, arm = arm,
          task_id = tid, template_id = meta$template_id, task_type = meta$task_type,
          tier = meta$tier, output_mode = meta$output_mode,
          rep = rep, run_status = st$run_status, reason = st$reason,
          n_pass = st$n_pass, n_total = st$n_total, score = st$score,
          constraint_ok = cons$ok, constraint_reason = cons$reason,
          out_tokens = cm$out_tokens, prompt_tokens = cm$prompt_tokens,
          total_tokens = cm$total_tokens, time_sec = round(cm$time_sec %||% NA, 2),
          call_ok = cm$ok))
        total <- total + 1L
        cat(sprintf("[%4d] %-22s %-9s %-18s rep%02d -> %s (%s tok)\n",
                    total, model$name, arm, tid, rep, st$run_status,
                    ifelse(is.na(cm$total_tokens), "?", cm$total_tokens)))
      }
    }
  }
}
cat(sprintf("Done. New runs: %d, skipped (already present): %d\n", total, skipped))
