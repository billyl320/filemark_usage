#!/usr/bin/env Rscript
# gen_tasks.R — expand templates into concrete, committed task instances under
# tasks/. Two families:
#   T1            -> small multi-issue composite templates (R/templates.R)
#   T2..T6        -> tiered "library" generator (R/lib_templates.R)
# Deterministic: same templates + params => same tasks.
#
# Each instance dir: seed.R, changes.json, feedback.md, prompt_control.txt,
# validate.R, meta.json (incl. tier, n_seed_lines, output_mode).

root <- normalizePath(file.path(dirname(sub("--file=", "",
          grep("--file=", commandArgs(FALSE), value = TRUE)[1])), ".."),
          mustWork = FALSE)
if (is.na(root) || !nzchar(root)) root <- normalizePath(".")
setwd(root)

source("R/json_min.R")
source("R/config.R")
source("R/gen_inputs.R")
source("R/templates.R")
source("R/lib_templates.R")

tasks_dir <- file.path(root, "tasks")
if (dir.exists(tasks_dir)) unlink(tasks_dir, recursive = TRUE)
dir.create(tasks_dir, showWarnings = FALSE)

manifest <- list()
counter <- new.env()

emit_task <- function(task_id, template_id, tier, built) {
  seed_lines <- built$seed_lines
  n_lines <- length(seed_lines)
  bounds <- TIER_BOUNDS[[tier]]
  if (n_lines < bounds[1] || n_lines > bounds[2])
    stop(sprintf("%s: %d lines outside tier %s bounds [%g, %g]",
                 task_id, n_lines, tier, bounds[1], bounds[2]))
  omode <- output_mode_for(n_lines)

  dir <- file.path(tasks_dir, task_id); dir.create(dir, showWarnings = FALSE)
  writeLines(seed_lines, file.path(dir, "seed.R"))

  changes <- lapply(built$changes, function(it) {
    it$selected_text <- trimws(paste(seed_lines[it$start_line:it$end_line], collapse = "\n"))
    it
  })
  assert_content_parity(changes)

  canonical <- list(task_id = task_id, template_id = template_id, tier = tier,
                    task_type = built$task_type, plotting = built$plotting,
                    output_mode = omode, n_seed_lines = n_lines,
                    task_instruction = built$task_instruction, changes = changes)
  json_write_file(canonical, file.path(dir, "changes.json"))

  fb <- build_feedback_md(file.path(dir, "seed.R"), seed_lines, changes,
                          exported = "deterministic (generated)")
  writeLines(fb, file.path(dir, "feedback.md"))
  writeLines(build_control_prompt(changes), file.path(dir, "prompt_control.txt"))
  writeLines(built$validate_code, file.path(dir, "validate.R"))

  meta <- list(task_id = task_id, template_id = template_id, tier = tier,
               task_type = built$task_type, plotting = built$plotting,
               output_mode = omode, n_seed_lines = n_lines,
               task_instruction = built$task_instruction, n_changes = length(changes))
  json_write_file(meta, file.path(dir, "meta.json"))
  manifest[[length(manifest) + 1L]] <<- meta
}

# ---- T1: small composite templates (balanced: a few instances per family) --
T1_PER_TEMPLATE <- 1L   # keep T1 count comparable to other tiers (6 families)
for (spec in build_template_specs()) {
  idx <- if (is.null(counter[[spec$template_id]])) 1L else counter[[spec$template_id]] + 1L
  counter[[spec$template_id]] <- idx
  if (idx > T1_PER_TEMPLATE) next
  built <- spec$builder(spec$params)
  task_id <- sprintf("t1_%s_%02d", spec$template_id, idx)
  emit_task(task_id, spec$template_id, "T1", built)
}

# ---- T2..T6: tiered library generator --------------------------------------
for (spec in build_library_specs()) {
  built <- build_library_task(spec$K, spec$n_flaw, spec$theme, spec$lo, spec$hi, spec$pad, spec$variant)
  idx <- if (is.null(counter[[spec$template_id]])) 1L else counter[[spec$template_id]] + 1L
  counter[[spec$template_id]] <- idx
  task_id <- sprintf("%s_%s_%02d", tolower(spec$tier), "lib", idx)
  emit_task(task_id, spec$template_id, spec$tier, built)
}

json_write_file(manifest, file.path(tasks_dir, "manifest.json"))

tiers <- factor(vapply(manifest, function(m) m$tier, character(1)), levels = TIER_LEVELS)
cat(sprintf("Generated %d task instances under tasks/\n", length(manifest)))
print(table(tier = tiers))
cat("output modes:\n"); print(table(vapply(manifest, function(m) m$output_mode, character(1))))
