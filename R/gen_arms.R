#!/usr/bin/env Rscript
# gen_arms.R: render the revision R1 arm inputs (docs/REVISION_EXPERIMENTS.md) next to
# the original task files. Never re-run R/gen_tasks.R (it deletes tasks/); this script
# only ADDS files (tasks/<id>/arm_<arm>.{txt,md} and tasks/<id>/arms_meta.json).
#
#   Rscript R/gen_arms.R            # gate + render
#   Rscript R/gen_arms.R --check    # gate only
#
# Gate: with default options the generalized renderers must reproduce every task's
# existing feedback.md and prompt_control.txt byte-for-byte (all 36 tasks).
#
# Arms (T4-T6 library tasks; one block per change, as in the original inputs):
#   fb_list    feedback wording, holistic list            (E-A: wording at fixed format)
#   ci_export  control wording, FileMark export           (E-A: format at fixed wording)
#   fb_lines   feedback wording, list + line numbers only (E-A component)
#   fb_quote   feedback wording, list + quoted span only  (E-A component)
#   off5       FileMark export, feedback wording, anchor moved 5 lines (E-B)
#   caller     FileMark export, feedback wording, anchor on the driver call line (E-B)
#   symptom    FileMark export, feedback wording, anchor on the function's return line (E-B)

args <- commandArgs(trailingOnly = TRUE)
check_only <- "--check" %in% args
setwd(normalizePath("."))
source("R/json_min.R")

# ---- generalized renderers (defaults = R/gen_inputs.R) ----------------------
render_export <- function(header, seed_lines, changes, text = "feedback", anchors = NULL) {
  md <- c(header, "", "---", "")
  for (i in seq_along(changes)) {
    it <- changes[[i]]
    sl <- if (is.null(anchors)) it$start_line else anchors[[i]][1]
    el <- if (is.null(anchors)) it$end_line else anchors[[i]][2]
    line_label <- if (sl == el) sprintf("line %d", sl) else sprintf("lines %d–%d", sl, el)
    sel <- trimws(paste(seed_lines[sl:el], collapse = "\n"))
    md <- c(md, sprintf("## Comment %d (%s)", i, line_label), "", "**Selected text:**", "```",
            sel, "```", "", sprintf("**Feedback:** %s", it[[text]]), "", "---", "")
  }
  md
}

render_list <- function(changes, seed_lines, text = "control_item", lines = FALSE, quote = FALSE) {
  bullets <- vapply(seq_along(changes), function(i) {
    it <- changes[[i]]
    sl <- it$start_line; el <- it$end_line
    lab <- if (sl == el) sprintf("line %d", sl) else sprintf("lines %d–%d", sl, el)
    sel <- trimws(paste(seed_lines[sl:el], collapse = "\n"))
    lead <- if (lines) sprintf("At %s: ", lab) else if (quote) sprintf("In `%s`: ", sel) else ""
    sprintf("%d. %s%s", i, lead, it[[text]])
  }, character(1))
  c("Please make the following changes to the script:", "", bullets)
}

same_bytes <- function(lines, path) {
  tf <- tempfile(); on.exit(unlink(tf)); writeLines(lines, tf)
  unname(tools::md5sum(tf) == tools::md5sum(path))
}

# ---- function structure of a library seed -----------------------------------
block_spans <- function(seed) {
  hdr <- grep("^analyze_block_[0-9]+ <- function\\(", seed)
  do.call(rbind, lapply(hdr, function(h) {
    close <- h + which(seed[(h + 1):length(seed)] == "}")[1]
    data.frame(block = as.integer(sub("^analyze_block_([0-9]+) .*", "\\1", seed[h])),
               start = h, end = close, return_line = close - 1L)
  }))
}

# off5 landing rule (pre-registered in docs/REVISION_EXPERIMENTS.md): shift 5 lines;
# skip blank and brace-only lines (an anchor must quote some code); never land on a
# flawed line or a symptom (return) line; clamp to the file
land_off5 <- function(line, seed, flawed, symptom_lines) {
  bad <- function(l) l < 1 || l > length(seed) || !nzchar(trimws(seed[l])) ||
                     trimws(seed[l]) %in% c("{", "}") ||
                     l %in% flawed || l %in% symptom_lines
  l <- min(line + 5L, length(seed))
  while (l <= length(seed) && bad(l)) l <- l + 1L
  if (l > length(seed)) { l <- line - 5L; while (l >= 1 && bad(l)) l <- l - 1L }
  l
}

where_is <- function(l, spans, driver_start) {
  hit <- spans[spans$start <= l & spans$end >= l, ]
  if (nrow(hit)) sprintf("function analyze_block_%d", hit$block[1])
  else if (l >= driver_start) "driver" else "header or data generator"
}

task_dirs <- sort(list.dirs("tasks", recursive = FALSE))
gate_fail <- 0L
rendered <- 0L
for (d in task_dirs) {
  id <- basename(d)
  ch <- json_read_file(file.path(d, "changes.json"))
  seed <- readLines(file.path(d, "seed.R"), warn = FALSE)
  fb_old <- readLines(file.path(d, "feedback.md"), warn = FALSE)
  header <- fb_old[1:3]                      # "# Feedback", "File: `<path at generation>`", "Exported"
  ok1 <- same_bytes(render_export(header, seed, ch$changes), file.path(d, "feedback.md"))
  ok2 <- same_bytes(render_list(ch$changes, seed), file.path(d, "prompt_control.txt"))
  if (!ok1 || !ok2) { gate_fail <- gate_fail + 1L
    cat(sprintf("GATE FAIL %s: feedback.md %s, prompt_control.txt %s\n", id, ok1, ok2)) }
  if (check_only || !ch$tier %in% c("T4", "T5", "T6")) next

  spans <- block_spans(seed)
  driver_start <- grep("^# ---- driver ----", seed)[1]
  flawed <- vapply(ch$changes, function(c) c$start_line, numeric(1))
  in_block <- lapply(flawed, function(l) spans[spans$start <= l & spans$end >= l, ])
  if (any(vapply(in_block, nrow, integer(1)) != 1)) stop(id, ": a flawed line is not inside one block")
  symptom <- vapply(in_block, function(s) s$return_line, numeric(1))
  caller <- vapply(in_block, function(s) {
    hit <- grep(sprintf("^res_%d <- analyze_block_%d\\(d\\)$", s$block, s$block), seed)
    if (length(hit) != 1) stop(id, ": no unique driver line for block ", s$block); hit }, numeric(1))
  off5 <- vapply(flawed, land_off5, numeric(1), seed = seed, flawed = flawed, symptom_lines = symptom)
  if (!all(grepl("^\\s*list\\(", seed[symptom]))) stop(id, ": a return line is not a list(...)")

  arm_files <- list(
    fb_list   = list(file = "arm_fb_list.txt",   lines = render_list(ch$changes, seed, text = "feedback")),
    ci_export = list(file = "arm_ci_export.md",  lines = render_export(header, seed, ch$changes, text = "control_item")),
    fb_lines  = list(file = "arm_fb_lines.txt",  lines = render_list(ch$changes, seed, text = "feedback", lines = TRUE)),
    fb_quote  = list(file = "arm_fb_quote.txt",  lines = render_list(ch$changes, seed, text = "feedback", quote = TRUE)),
    off5      = list(file = "arm_off5.md",       lines = render_export(header, seed, ch$changes, anchors = lapply(off5, function(l) c(l, l)))),
    caller    = list(file = "arm_caller.md",     lines = render_export(header, seed, ch$changes, anchors = lapply(caller, function(l) c(l, l)))),
    symptom   = list(file = "arm_symptom.md",    lines = render_export(header, seed, ch$changes, anchors = lapply(symptom, function(l) c(l, l)))))
  for (a in arm_files) writeLines(a$lines, file.path(d, a$file))
  meta <- list(task_id = id, tier = ch$tier, arms = names(arm_files),
    anchors = lapply(seq_along(flawed), function(i) list(
      change = i, flawed_line = flawed[i], block = in_block[[i]]$block,
      off5_line = off5[i], off5_lands_in = where_is(off5[i], spans, driver_start),
      caller_line = caller[i], symptom_line = symptom[i])))
  json_write_file(meta, file.path(d, "arms_meta.json"))
  rendered <- rendered + 1L
}
cat(sprintf("GATE: %d of %d tasks reproduce feedback.md and prompt_control.txt byte-for-byte\n",
            length(task_dirs) - gate_fail, length(task_dirs)))
if (gate_fail) quit(save = "no", status = 1)
if (!check_only) cat(sprintf("rendered 7 arms for %d T4-T6 tasks\n", rendered))
