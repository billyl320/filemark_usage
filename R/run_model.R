# run_model.R — build the prompt for one (task, arm), call one model, and
# extract the generated R script. Provider-specific token usage is captured.
#
# Depends on json_min.R (sourced by caller).

# ---- prompt construction ----------------------------------------------------

build_prompt <- function(task_dir, arm) {
  meta <- json_read_file(file.path(task_dir, "meta.json"))
  seed <- paste(readLines(file.path(task_dir, "seed.R"), warn = FALSE), collapse = "\n")
  arm_block <- if (arm == "treatment") {
    paste(readLines(file.path(task_dir, "feedback.md"), warn = FALSE), collapse = "\n")
  } else {
    paste(readLines(file.path(task_dir, "prompt_control.txt"), warn = FALSE), collapse = "\n")
  }
  instr <- if (nzchar(meta$task_instruction)) paste0("- ", meta$task_instruction, "\n") else ""

  paste0(
    "You are an expert R programmer. You are given an R script that is flawed or ",
    "incomplete, followed by requested changes.\n\n",
    "Return a COMPLETE, corrected R script that:\n",
    "- runs non-interactively with Rscript\n",
    "- uses base R only: no library() or require() calls, and no external packages ",
    "(no ggplot2, dplyr, tidyverse, data.table, caret, etc.)\n",
    "- preserves the variable names referenced in the requests\n",
    instr,
    "\nRespond with ONLY the R code in a single ```r code block, and nothing else.\n\n",
    "--- Current script (seed.R) ---\n", seed, "\n\n",
    "--- Requested changes ---\n", arm_block, "\n"
  )
}

# ---- extract R code from a model response -----------------------------------

extract_r_code <- function(txt) {
  lines <- strsplit(txt, "\n", fixed = TRUE)[[1]]
  fence <- grep("^\\s*```", lines)
  if (length(fence) >= 2) {
    # take content of the first fenced block
    start <- fence[1] + 1L
    end   <- fence[2] - 1L
    if (end >= start) return(paste(lines[start:end], collapse = "\n"))
  }
  # no usable fence: return the raw text (it may already be code)
  txt
}

# ---- provider calls ---------------------------------------------------------

# Returns list(ok, text, prompt_tokens, out_tokens, raw)
call_ollama <- function(call_id, prompt, rep) {
  body <- list(model = call_id, prompt = prompt, stream = FALSE,
               options = list(temperature = OLLAMA_TEMP, seed = as.numeric(rep)))
  bf <- tempfile(fileext = ".json"); on.exit(unlink(bf), add = TRUE)
  json_write_file(body, bf)
  # NOTE: system2 does not shell-quote args; a header with a space would be
  # word-split and curl would treat the tail as a second URL. Quote it.
  raw <- tryCatch(
    system2("curl", c("-s", "-4", "-m", as.character(GEN_TIMEOUT_S), OLLAMA_URL,
                      "-H", shQuote("Content-Type: application/json"),
                      "--data", paste0("@", bf)),
            stdout = TRUE, stderr = FALSE),
    error = function(e) character(0))
  raw <- paste(raw, collapse = "\n")
  if (!nzchar(raw)) return(list(ok = FALSE, text = "", prompt_tokens = NA, out_tokens = NA, raw = raw))
  parsed <- tryCatch(json_parse(raw), error = function(e) NULL)
  if (is.null(parsed) || is.null(parsed$response)) {
    return(list(ok = FALSE, text = "", prompt_tokens = NA, out_tokens = NA, raw = raw))
  }
  list(ok = TRUE, text = parsed$response,
       prompt_tokens = if (!is.null(parsed$prompt_eval_count)) parsed$prompt_eval_count else NA,
       out_tokens    = if (!is.null(parsed$eval_count)) parsed$eval_count else NA,
       raw = raw)
}

# Returns list(ok, text, prompt_tokens, out_tokens, raw)
call_claude <- function(call_id, prompt) {
  pf <- tempfile(fileext = ".txt"); on.exit(unlink(pf), add = TRUE)
  writeLines(prompt, pf)
  raw <- tryCatch(
    system2("claude", c("-p", "--model", call_id, "--output-format", "json"),
            stdin = pf, stdout = TRUE, stderr = TRUE),
    error = function(e) character(0))
  raw <- paste(raw, collapse = "\n")
  if (!nzchar(raw)) return(list(ok = FALSE, text = "", prompt_tokens = NA, out_tokens = NA, raw = raw))
  parsed <- tryCatch(json_parse(raw), error = function(e) NULL)
  if (is.null(parsed) || is.null(parsed$result)) {
    return(list(ok = FALSE, text = "", prompt_tokens = NA, out_tokens = NA, raw = raw))
  }
  usage <- parsed$usage
  list(ok = TRUE, text = parsed$result,
       prompt_tokens = if (!is.null(usage$input_tokens)) usage$input_tokens else NA,
       out_tokens    = if (!is.null(usage$output_tokens)) usage$output_tokens else NA,
       raw = raw)
}

# ---- one model call end-to-end ---------------------------------------------
# Returns list with text/tokens/time and writes raw response + candidate.R.
call_model <- function(model, task_dir, arm, rep, run_dir) {
  prompt <- build_prompt(task_dir, arm)
  t0 <- Sys.time()
  resp <- if (model$provider == "ollama") call_ollama(model$call_id, prompt, rep)
          else                            call_claude(model$call_id, prompt)
  elapsed <- as.numeric(difftime(Sys.time(), t0, units = "secs"))

  dir.create(run_dir, showWarnings = FALSE, recursive = TRUE)
  writeLines(prompt, file.path(run_dir, "prompt.txt"))
  writeLines(resp$raw %||% "", file.path(run_dir, "response_raw.txt"))

  code <- if (resp$ok) extract_r_code(resp$text) else ""
  writeLines(code, file.path(run_dir, "candidate.R"))

  list(ok = resp$ok, candidate = file.path(run_dir, "candidate.R"),
       prompt_tokens = resp$prompt_tokens, out_tokens = resp$out_tokens,
       total_tokens = sum(c(resp$prompt_tokens, resp$out_tokens), na.rm = TRUE),
       time_sec = elapsed)
}

`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
