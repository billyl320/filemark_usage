#!/usr/bin/env Rscript
# collateral.R: collateral damage, i.e. edits that change a block the reviewer did NOT
# ask to change (revision R1; docs/REVISION_EXPERIMENTS.md Section 5; referee comments
# R3.4 and R3.5). The task validators check only the flawed blocks, so a misdirected
# edit to a correct block would go unseen. Applies to library tasks with unflawed blocks
# (T3-T6; in T2 every block is flawed). The unmodified seed and each candidate run in
# scratch directories, and every UNFLAWED block is compared with the seed's in two ways:
#   result: res_<i> differs from the seed's (all.equal, tolerance 1e-8; a missing
#           result counts as changed). This is the damage outcome.
#   code:   analyze_block_<i> differs from the seed's after parse and deparse (comments
#           and layout ignored). An edit that leaves the result unchanged is harmless.
# No block uses random numbers (make_data() runs once, after set.seed(42)), so a result
# changes only if the block's code, the data (make_data), or the driver changed.
# Read-only on tasks/ and every run directory. The frozen scorer (R/run_candidate.R) is
# only executed, to confirm that the reference fixes pass their validators.
#
#   Rscript R/collateral.R --validate
#   Rscript R/collateral.R --wave main --tag original_strict
#   Rscript R/collateral.R --wave main --lenient results/rescore_lenient_main.csv --tag original_lenient
#   Rscript R/collateral.R --wave patch --tag original_patch_strict
#   Rscript R/collateral.R --csv <results csv> --tag <tag>
#
# Writes results/collateral/<tag>_runs.csv (one row per run with a candidate) and
# <tag>_summary.csv (model x arm x tier); --validate writes validation_tasks.csv and
# validation_planted.csv. Base R only.

args <- commandArgs(trailingOnly = TRUE)
get_opt <- function(flag, default = NULL) { i <- which(args == flag)
  if (length(i) && i < length(args)) args[i + 1L] else default }
validate_only <- "--validate" %in% args
wave <- get_opt("--wave", "main"); in_csv <- get_opt("--csv"); len_csv <- get_opt("--lenient")
tag <- get_opt("--tag"); cores <- as.integer(get_opt("--cores", "8"))
setwd(normalizePath("."))
source("R/json_min.R"); source("R/lib_templates.R")
suppressWarnings(library(parallel))
OUT_DIR <- "results/collateral"; dir.create(OUT_DIR, showWarnings = FALSE)
scratch <- file.path(tempdir(), "collateral"); dir.create(scratch, showWarnings = FALSE)
BLOCK_TAG <- "(?<=# \\[block )[0-9]+(?=\\])"

# run one script in a child process (warnings muffled as in the scorer, 60 s limit).
# Returns list(res = the res_<i> objects, fun = deparsed make_data and analyze_block_<i>),
# or NULL if the script failed.
run_blocks <- function(tag, lines = NULL, path = NULL) {
  wd <- file.path(scratch, tag); dir.create(wd, showWarnings = FALSE, recursive = TRUE)
  on.exit(unlink(wd, recursive = TRUE))
  if (is.null(path)) writeLines(lines, file.path(wd, "candidate.R")) else
    file.copy(path, file.path(wd, "candidate.R"), overwrite = TRUE)
  rds <- file.path(normalizePath(wd), "res.rds")
  code <- sprintf(paste(
    "{ setwd(%s); e <- new.env(parent = globalenv());",
    "ok <- tryCatch({ withCallingHandlers(source('candidate.R', local = e),",
    "warning = function(w) invokeRestart('muffleWarning')); TRUE }, error = function(err) FALSE);",
    "if (ok) saveRDS(list(res = mget(ls(e, pattern = '^res_[0-9]+$'), envir = e),",
    "fun = lapply(mget(ls(e, pattern = '^(make_data|analyze_block_[0-9]+)$'), envir = e), deparse)), %s) }"),
    deparse(normalizePath(wd)), deparse(rds))
  system2("Rscript", c("-e", shQuote(code)), stdout = FALSE, stderr = FALSE, timeout = 60)
  if (file.exists(rds)) readRDS(rds) else NULL
}

block_ids <- function(lines) as.integer(sub("^analyze_block_([0-9]+) <- function.*$", "\\1",
  grep("^analyze_block_[0-9]+ <- function", lines, value = TRUE)))
task_changes <- function(task) json_read_file(file.path("tasks", task, "changes.json"))$changes
change_block <- function(ch) {
  m <- regmatches(ch$selected_text, gregexpr(BLOCK_TAG, ch$selected_text, perl = TRUE))[[1]]
  if (length(m) != 1L) stop("a change does not name exactly one block: ", ch$selected_text)
  as.integer(m)
}

task_info <- function(task) {
  lines <- readLines(file.path("tasks", task, "seed.R"), warn = FALSE)
  blocks <- block_ids(lines); fl <- sort(unique(vapply(task_changes(task), change_block, 1L)))
  if (!all(fl %in% blocks)) stop("flawed block missing from the seed: ", task)
  list(lines = lines, blocks = blocks, flawed = fl, unflawed = setdiff(blocks, fl),
       ref = run_blocks(paste0("seed_", task), lines = lines))
}

# blocks whose result (or deparsed code) differs from the seed's; all.equal can fail on
# results of a different structure, which then count as changed unless identical
same_result <- function(a, b) tryCatch(isTRUE(all.equal(a, b, tolerance = 1e-8, check.attributes = FALSE)),
                                       error = function(e) identical(a, b))
changed_ids <- function(cand, ref, ids) ids[vapply(ids, function(i) { k <- paste0("res_", i)
  !(k %in% names(cand$res)) || !same_result(cand$res[[k]], ref$res[[k]]) }, TRUE)]
edited_ids <- function(cand, ref, ids) ids[vapply(ids, function(i) {
  k <- sprintf("analyze_block_%d", i); !identical(cand$fun[[k]], ref$fun[[k]]) }, TRUE)]

# the seed with every flaw line replaced by its correct form, rebuilt from the block
# templates exactly as R/lib_templates.R assembled the task (kinds rotate by variant)
reference_fix <- function(task, info) {
  variant <- as.integer(sub("^t[0-9]_lib_0*([0-9]+)$", "\\1", task))
  offset <- (variant - 1L) %% length(LIB_KINDS); fixed <- info$lines
  for (ch in task_changes(task)) {
    i <- change_block(ch); kind <- LIB_KINDS[[((i - 1L + offset) %% length(LIB_KINDS)) + 1L]]
    bad <- kind(sprintf("analyze_block_%d", i), sprintf("res_%d", i), i, TRUE)$body
    good <- kind(sprintf("analyze_block_%d", i), sprintf("res_%d", i), i, FALSE)$body
    k <- which(bad != good)
    if (length(k) != 1L || !identical(bad[k], info$lines[ch$start_line]))
      stop("template does not reproduce the flaw line: ", task, " block ", i)
    fixed[ch$start_line] <- good[k]
  }
  fixed
}

# validator outcome of a script under the frozen scorer
score_script <- function(task, lines) {
  wd <- file.path(scratch, paste0("score_", task)); dir.create(wd, showWarnings = FALSE, recursive = TRUE)
  on.exit(unlink(wd, recursive = TRUE))
  cand <- file.path(normalizePath(wd), "candidate.R"); out <- file.path(normalizePath(wd), "out.json")
  writeLines(lines, cand)
  system2("Rscript", c("R/run_candidate.R", shQuote(cand), shQuote(file.path("tasks", task, "validate.R")),
                       shQuote(out), "30"), stdout = FALSE, stderr = FALSE, timeout = 120)
  if (file.exists(out)) json_read_file(out)$run_status else "no output"
}

plant <- function(lines, i, stmt) {
  h <- grep(sprintf("^analyze_block_%d <- function\\(d\\) \\{$", i), lines)
  if (length(h) != 1L) stop("no unique header for block ", i)
  append(lines, paste0("  ", stmt), after = h)
}

if (validate_only) {
  tasks <- sort(grep("^t[2-6]_lib_[0-9]+$", basename(list.dirs("tasks", recursive = FALSE)), value = TRUE))
  info <- setNames(mclapply(tasks, task_info, mc.cores = cores), tasks)
  vt <- do.call(rbind, mclapply(tasks, function(t) { x <- info[[t]]
    again <- run_blocks(paste0("seed2_", t), lines = x$lines)
    fix <- reference_fix(t, x); fr <- run_blocks(paste0("fix_", t), lines = fix)
    data.frame(task_id = t, blocks = length(x$blocks), flawed = length(x$flawed),
      unflawed = length(x$unflawed),
      seed_runs = !is.null(x$ref) && setequal(names(x$ref$res), paste0("res_", x$blocks)),
      seed_reproducible = !is.null(again) && length(changed_ids(again, x$ref, x$blocks)) == 0L &&
        length(edited_ids(again, x$ref, x$blocks)) == 0L,
      fix_lines_changed = sum(fix != x$lines), fix_validator = score_script(t, fix),
      fix_unflawed_changed = if (is.null(fr)) NA else length(changed_ids(fr, x$ref, x$unflawed)),
      fix_unflawed_edited = if (is.null(fr)) NA else length(edited_ids(fr, x$ref, x$unflawed)),
      fix_flawed_changed = if (is.null(fr)) NA else length(changed_ids(fr, x$ref, x$flawed)))
  }, mc.cores = cores))
  write.csv(vt, file.path(OUT_DIR, "validation_tasks.csv"), row.names = FALSE)
  pl <- do.call(rbind, lapply(tasks, function(t) if (length(info[[t]]$unflawed))
    data.frame(task_id = t, block = info[[t]]$unflawed)))
  hits <- mclapply(seq_len(nrow(pl)), function(k) { t <- pl$task_id[k]; i <- pl$block[k]; x <- info[[t]]
    hard <- run_blocks(paste0("ph_", k), lines = plant(x$lines, i, 'return("planted")'))
    soft <- run_blocks(paste0("ps_", k), lines = plant(x$lines, i, "d <- d[-1, , drop = FALSE]"))
    ok <- function(r, f) !is.null(r) && identical(f(r, x$ref, x$blocks), i)
    c(hard_result = ok(hard, changed_ids), hard_code = ok(hard, edited_ids),
      soft_result = ok(soft, changed_ids), soft_code = ok(soft, edited_ids))
  }, mc.cores = cores, mc.preschedule = FALSE)
  pl <- cbind(pl, do.call(rbind, hits))
  write.csv(pl, file.path(OUT_DIR, "validation_planted.csv"), row.names = FALSE)
  app <- vt$unflawed > 0
  pass <- all(vt$seed_runs, vt$seed_reproducible, vt$fix_lines_changed == vt$flawed,
              vt$fix_validator == "correct", vt$fix_unflawed_changed[app] == 0,
              vt$fix_unflawed_edited[app] == 0, vt$fix_flawed_changed == vt$flawed,
              pl$hard_result, pl$hard_code, pl$soft_code)
  cat(sprintf(paste0("validation: %d tasks (%d with unflawed blocks; T2 has none)\n",
    "  seeds run and reproduce every block: %d of %d\n",
    "  reference fixes (flaw lines replaced from the templates): validator correct %d of %d;",
    " unflawed results changed in %d tasks; every flawed result changed in %d of %d\n",
    "  planted damage in %d unflawed blocks: return(\"planted\") detected %d (result) and %d (code);",
    " one data row dropped detected %d (result) and %d (code)\n%s\n"),
    nrow(vt), sum(app), sum(vt$seed_runs & vt$seed_reproducible), nrow(vt),
    sum(vt$fix_validator == "correct"), nrow(vt), sum(vt$fix_unflawed_changed[app] != 0),
    sum(vt$fix_flawed_changed == vt$flawed), nrow(vt), nrow(pl), sum(pl$hard_result),
    sum(pl$hard_code), sum(pl$soft_result), sum(pl$soft_code), if (pass) "VALIDATION PASS" else "VALIDATION FAIL"))
  quit(save = "no", status = if (pass) 0 else 1)
}

if (is.null(tag)) stop("--tag is required")
d <- if (!is.null(in_csv)) read.csv(in_csv, stringsAsFactors = FALSE) else if (wave == "main")
  read.csv("results/results_main_agentic.csv", stringsAsFactors = FALSE) else if (wave == "patch") {
  p <- rbind(read.csv("results/results_local.csv", stringsAsFactors = FALSE),
             read.csv("results/results_claude.csv", stringsAsFactors = FALSE))
  p[p$tier %in% c("T4", "T5", "T6"), ]                    # as R/appendix_patch_stats.R
} else stop("--wave must be main or patch")
runs_dirs <- c("results/runs_r1", "results/runs")
if (!is.null(len_csv)) {                                  # lenient scoring replaces the status
  l <- read.csv(len_csv, stringsAsFactors = FALSE)
  d$run_status <- l$run_status[match(d$run_id, l$run_id)]
  runs_dirs <- c("results/runs_lenient", runs_dirs)       # lenient candidates where they differ
}
d <- d[grepl("^t[3-6]_lib_", d$task_id) & d$run_status != "error", ]
candidate_path <- function(id) {
  for (r in runs_dirs) { p <- file.path(r, id, "candidate.R"); if (file.exists(p)) return(p) }
  NA_character_
}
tasks <- sort(unique(d$task_id))
info <- setNames(mclapply(tasks, task_info, mc.cores = cores), tasks)
if (any(vapply(info, function(x) is.null(x$ref), TRUE))) stop("a seed failed to run")
cat(sprintf("collateral %s: %d runs with a candidate (%s scoring)\n", tag, nrow(d),
            if (is.null(len_csv)) "strict" else "lenient"))
check_run <- function(k) {
  x <- info[[d$task_id[k]]]; p <- candidate_path(d$run_id[k])
  r <- if (is.na(p)) NULL else run_blocks(paste0("c_", k), path = p)
  ch <- if (is.null(r)) integer(0) else changed_ids(r, x$ref, x$unflawed)
  ed <- if (is.null(r)) integer(0) else edited_ids(r, x$ref, x$unflawed)
  miss <- if (is.null(r)) integer(0) else x$unflawed[!paste0("res_", x$unflawed) %in% names(r$res)]
  data.frame(run_id = d$run_id[k], model = d$model[k], arm = d$arm[k], task_id = d$task_id[k],
    tier = d$tier[k], rep = d$rep[k], run_status = d$run_status[k], n_unflawed = length(x$unflawed),
    checked = !is.null(r), unflawed_changed = if (is.null(r)) NA else length(ch),
    unflawed_edited = if (is.null(r)) NA else length(ed),
    data_changed = if (is.null(r)) NA else !identical(r$fun$make_data, x$ref$fun$make_data),
    flawed_changed = if (is.null(r)) NA else length(changed_ids(r, x$ref, x$flawed)),
    changed_ids = paste(ch, collapse = " "), edited_ids = paste(ed, collapse = " "),
    note = if (is.na(p)) "no candidate file" else if (is.null(r)) "candidate did not run" else
      if (length(miss)) paste("missing results:", paste(miss, collapse = " ")) else "",
    stringsAsFactors = FALSE)
}
# a run whose comparison fails is kept as unchecked, with the error as its note
res <- mclapply(seq_len(nrow(d)), function(k) tryCatch(check_run(k), error = function(e)
  data.frame(run_id = d$run_id[k], model = d$model[k], arm = d$arm[k], task_id = d$task_id[k],
    tier = d$tier[k], rep = d$rep[k], run_status = d$run_status[k],
    n_unflawed = length(info[[d$task_id[k]]]$unflawed), checked = FALSE, unflawed_changed = NA,
    unflawed_edited = NA, data_changed = NA, flawed_changed = NA, changed_ids = "", edited_ids = "",
    note = paste("comparison failed:", conditionMessage(e)), stringsAsFactors = FALSE)),
  mc.cores = cores, mc.preschedule = FALSE)
tab <- do.call(rbind, res)
write.csv(tab, file.path(OUT_DIR, paste0(tag, "_runs.csv")), row.names = FALSE)

g <- split(tab, list(tab$model, tab$arm, tab$tier), drop = TRUE)
sm <- do.call(rbind, lapply(g, function(s) { ck <- s[s$checked, ]
  data.frame(model = s$model[1], arm = s$arm[1], tier = s$tier[1], runs = nrow(s), checked = nrow(ck),
    damaged = sum(ck$unflawed_changed > 0), edited = sum(ck$unflawed_edited > 0),
    harmless_edit = sum(ck$unflawed_edited > 0 & ck$unflawed_changed == 0),
    data_changed = sum(ck$data_changed), pct_damaged = round(100 * mean(ck$unflawed_changed > 0), 2))
}))
sm <- sm[order(sm$model, sm$tier, sm$arm), ]
write.csv(sm, file.path(OUT_DIR, paste0(tag, "_summary.csv")), row.names = FALSE)
cat(sprintf("collateral %s: %d of %d runs checked; %d with an unflawed result changed (%d of them in %s);",
            tag, sum(tab$checked), nrow(tab), sum(tab$unflawed_changed > 0, na.rm = TRUE),
            sum(tab$unflawed_changed > 0 & tab$arm == "treatment", na.rm = TRUE), "treatment"),
    sprintf("%d with an unflawed block edited\n", sum(tab$unflawed_edited > 0, na.rm = TRUE)))
print(sm[sm$damaged > 0 | sm$edited > 0, ], row.names = FALSE)
