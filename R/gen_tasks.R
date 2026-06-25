#!/usr/bin/env Rscript
# gen_tasks.R — expand parametric templates into concrete, committed task
# instances under tasks/. Deterministic: same templates + params => same tasks.
#
# Each instance directory contains:
#   seed.R            flawed/incomplete starting script
#   changes.json      canonical requested changes (single source of truth)
#   feedback.md       TREATMENT input (FileMark format) derived from changes.json
#   prompt_control.txt CONTROL input (holistic prompt) derived from changes.json
#   validate.R        defines check(env) -> list(pass, reason)
#   meta.json         task_type, template_id, params, plotting, task_instruction

root <- normalizePath(file.path(dirname(sub("--file=", "",
          grep("--file=", commandArgs(FALSE), value = TRUE)[1])), ".."),
          mustWork = FALSE)
if (is.na(root) || !nzchar(root)) root <- normalizePath(".")
setwd(root)

source("R/json_min.R")
source("R/gen_inputs.R")
source("R/templates.R")

tasks_dir <- file.path(root, "tasks")
if (dir.exists(tasks_dir)) unlink(tasks_dir, recursive = TRUE)
dir.create(tasks_dir, showWarnings = FALSE)

specs <- build_template_specs()

manifest <- list()
counter <- new.env()

for (spec in specs) {
  built <- spec$builder(spec$params)
  # zero-padded per-template index
  idx <- if (is.null(counter[[spec$template_id]])) 1L else counter[[spec$template_id]] + 1L
  counter[[spec$template_id]] <- idx
  task_id <- sprintf("%s_%02d", spec$template_id, idx)
  dir <- file.path(tasks_dir, task_id)
  dir.create(dir, showWarnings = FALSE)

  seed_lines <- built$seed_lines
  writeLines(seed_lines, file.path(dir, "seed.R"))

  # attach selected_text (derived from seed) to each change for the canonical record
  changes <- lapply(built$changes, function(it) {
    it$selected_text <- trimws(paste(seed_lines[it$start_line:it$end_line], collapse = "\n"))
    it
  })
  assert_content_parity(changes)

  canonical <- list(
    task_id = task_id,
    template_id = spec$template_id,
    params = spec$params,
    task_type = built$task_type,
    plotting = built$plotting,
    task_instruction = built$task_instruction,
    changes = changes
  )
  json_write_file(canonical, file.path(dir, "changes.json"))

  # derive both arms from the canonical changes
  fb <- build_feedback_md(file.path(dir, "seed.R"), seed_lines, changes,
                          exported = "deterministic (generated)")
  writeLines(fb, file.path(dir, "feedback.md"))
  writeLines(build_control_prompt(changes), file.path(dir, "prompt_control.txt"))

  writeLines(built$validate_code, file.path(dir, "validate.R"))

  meta <- list(task_id = task_id, template_id = spec$template_id,
               task_type = built$task_type, plotting = built$plotting,
               task_instruction = built$task_instruction, params = spec$params,
               n_changes = length(changes))
  json_write_file(meta, file.path(dir, "meta.json"))

  manifest[[length(manifest) + 1L]] <- meta
}

# write a flat manifest for downstream sampling / reproducibility
json_write_file(manifest, file.path(tasks_dir, "manifest.json"))

types <- table(vapply(manifest, function(m) m$task_type, character(1)))
cat(sprintf("Generated %d task instances under tasks/\n", length(manifest)))
print(types)
