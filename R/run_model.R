# run_model.R — build the prompt for one (task, arm), call one model, and
# extract the generated R script. Provider-specific token usage is captured.
#
# Depends on json_min.R (sourced by caller).

# ---- prompt construction ----------------------------------------------------

# Requested-changes block per arm. control/treatment are the original inputs; the
# other arms are revision R1 inputs rendered by R/gen_arms.R (docs/REVISION_EXPERIMENTS.md).
ARM_FILES <- c(control = "prompt_control.txt", treatment = "feedback.md",
               fb_list = "arm_fb_list.txt", ci_export = "arm_ci_export.md",
               fb_lines = "arm_fb_lines.txt", fb_quote = "arm_fb_quote.txt",
               off5 = "arm_off5.md", caller = "arm_caller.md", symptom = "arm_symptom.md")

# Output mode actually requested. "editblock_force" / "full_force" (revision E-C) apply
# the edit-block or full-rewrite contract regardless of tier; every other contract
# keeps the task's own output_mode, exactly as in the original runs.
effective_mode <- function(meta, contract) {
  if (identical(contract, "editblock_force")) "patch"
  else if (identical(contract, "full_force")) "full"
  else meta$output_mode %||% "full"
}

build_prompt <- function(task_dir, arm, contract = "patch") {
  meta <- json_read_file(file.path(task_dir, "meta.json"))
  seed <- paste(readLines(file.path(task_dir, "seed.R"), warn = FALSE), collapse = "\n")
  if (!arm %in% names(ARM_FILES)) stop("unknown arm: ", arm)
  arm_path <- file.path(task_dir, ARM_FILES[[arm]])
  if (!file.exists(arm_path)) stop("arm input missing (run R/gen_arms.R): ", arm_path)
  arm_block <- paste(readLines(arm_path, warn = FALSE), collapse = "\n")
  instr <- if (nzchar(meta$task_instruction)) paste0("- ", meta$task_instruction, "\n") else ""

  # output contract differs by tier size; for large tiers the contract style is
  # selectable: "patch" (function definitions; the main experiment) or
  # "editblock" (aider-style SEARCH/REPLACE; see docs/EDITBLOCK_VALIDATION.md).
  out_rule <- if (effective_mode(meta, contract) != "patch") paste0(
    "Return the COMPLETE corrected script (every line), ready to run with Rscript.\n"
  ) else if (contract %in% c("editblock", "editblock_force")) paste0(
    "This script is large. Return your changes ONLY as one or more edit blocks, nothing else. ",
    "Each block has exactly this form:\n",
    "<<<<<<< SEARCH\n(exact lines copied verbatim from the current script)\n",
    "=======\n(the replacement lines)\n>>>>>>> REPLACE\n",
    "The SEARCH text must match the current script exactly (including whitespace) and must be ",
    "unique in the file. Use one block per change. Do not include any other text.\n"
  ) else paste0(
    "This script is large. Return ONLY the corrected, COMPLETE definitions of the ",
    "function(s) you changed — each as a top-level assignment `name <- function(...) { ... }`. ",
    "Do NOT return the unchanged functions, the data generator, the driver, or any commentary.\n")

  paste0(
    "You are an expert R programmer. You are given an R script that is flawed or ",
    "incomplete, followed by requested changes.\n\n",
    "Requirements:\n",
    "- use base R only: no library() or require() calls, and no external packages ",
    "(no ggplot2, dplyr, tidyverse, data.table, caret, etc.)\n",
    "- preserve the variable and function names referenced in the requests\n",
    instr, "- ", out_rule,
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
  opts <- list(temperature = OLLAMA_TEMP, seed = as.numeric(rep),
               num_predict = OLLAMA_NUM_PREDICT)
  # num_ctx only when set (--num-ctx), so the default request matches the original runs
  if (!is.na(OLLAMA_NUM_CTX)) opts$num_ctx <- as.numeric(OLLAMA_NUM_CTX)
  body <- list(model = call_id, prompt = prompt, stream = FALSE, options = opts)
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
  if (!nzchar(raw)) return(list(ok = FALSE, rate_limited = FALSE, text = "", prompt_tokens = NA, out_tokens = NA, raw = raw))
  parsed <- tryCatch(json_parse(raw), error = function(e) NULL)
  if (is.null(parsed) || is.null(parsed$response)) {
    return(list(ok = FALSE, rate_limited = FALSE, text = "", prompt_tokens = NA, out_tokens = NA, raw = raw))
  }
  list(ok = TRUE, rate_limited = FALSE, text = parsed$response,
       prompt_tokens = if (!is.null(parsed$prompt_eval_count)) parsed$prompt_eval_count else NA,
       out_tokens    = if (!is.null(parsed$eval_count)) parsed$eval_count else NA,
       raw = raw)
}

# Returns list(ok, rate_limited, text, prompt_tokens, out_tokens, raw)
# out_tokens = generation tokens (cache-immune, comparable across providers).
# prompt_tokens = true input incl. cache (input + cache_read + cache_creation).
call_claude <- function(call_id, prompt) {
  pf <- tempfile(fileext = ".txt"); ef <- tempfile(fileext = ".err")
  on.exit({ unlink(pf); unlink(ef) }, add = TRUE)
  writeLines(prompt, pf)
  raw <- tryCatch(
    system2("timeout", c(as.character(CLAUDE_TIMEOUT_S),
                         "claude", "-p", "--model", call_id, "--output-format", "json"),
            stdin = pf, stdout = TRUE, stderr = ef),
    error = function(e) character(0))
  raw <- paste(raw, collapse = "\n")
  errtxt <- if (file.exists(ef)) paste(readLines(ef, warn = FALSE), collapse = "\n") else ""

  parsed <- tryCatch(json_parse(raw), error = function(e) NULL)
  success <- !is.null(parsed) && !is.null(parsed$result) && !isTRUE(parsed$is_error)

  # Only inspect for rate/usage limits when the call did NOT succeed — otherwise
  # the model's own output (which may contain words like "exceeded") false-positives.
  if (!success) {
    # Authoritative signal: Claude CLI returns is_error + api_error_status 429/529
    # with result text like "You've hit your session limit ...".
    api_status <- suppressWarnings(as.integer(parsed$api_error_status))
    rl_pat <- paste0("rate.?limit|usage limit|session limit|weekly limit|hit your|",
                     "reached your|usage cap|overloaded|out of (credits|usage)|",
                     "too many requests|exceeded your|resets ")
    txt <- paste(errtxt, if (!is.null(parsed$result)) parsed$result else "")
    limited <- (length(api_status) == 1 && !is.na(api_status) && api_status %in% c(429, 529)) ||
               grepl("\"api_error_status\"\\s*:\\s*(429|529)", raw) ||
               grepl(rl_pat, txt, ignore.case = TRUE)
    return(list(ok = FALSE, rate_limited = isTRUE(limited), text = "",
                prompt_tokens = NA, out_tokens = NA, raw = paste(raw, errtxt)))
  }
  u <- parsed$usage
  inp <- sum(c(u$input_tokens, u$cache_read_input_tokens, u$cache_creation_input_tokens), na.rm = TRUE)
  list(ok = TRUE, rate_limited = FALSE, text = parsed$result,
       prompt_tokens = if (inp > 0) inp else NA,
       out_tokens    = if (!is.null(u$output_tokens)) u$output_tokens else NA,
       raw = raw)
}

# ---- one model call end-to-end ---------------------------------------------
# For patch-mode tasks, splice the returned functions into the seed (apply_patch).
# Returns list with ok/patch_ok/reason, candidate path, tokens, time.
call_model <- function(model, task_dir, arm, rep, run_dir, contract = "patch") {
  meta <- json_read_file(file.path(task_dir, "meta.json"))
  omode <- effective_mode(meta, contract)
  prompt <- build_prompt(task_dir, arm, contract)
  t0 <- Sys.time()
  resp <- if (model$provider == "ollama") call_ollama(model$call_id, prompt, rep)
          else                            call_claude(model$call_id, prompt)
  elapsed <- as.numeric(difftime(Sys.time(), t0, units = "secs"))

  dir.create(run_dir, showWarnings = FALSE, recursive = TRUE)
  writeLines(prompt, file.path(run_dir, "prompt.txt"))
  writeLines(resp$raw %||% "", file.path(run_dir, "response_raw.txt"))

  code <- if (resp$ok) extract_r_code(resp$text) else ""
  writeLines(code, file.path(run_dir, "model_code.R"))   # raw extracted code (pre-splice)

  patch_ok <- NA; patch_reason <- ""
  if (omode == "patch") {
    if (!resp$ok) { patch_ok <- FALSE; patch_reason <- "model call failed"
      writeLines("stop('no model output')", file.path(run_dir, "candidate.R"))
    } else {
      seed_lines <- readLines(file.path(task_dir, "seed.R"), warn = FALSE)
      pr <- if (contract %in% c("editblock", "editblock_force")) apply_editblocks(seed_lines, code)
            else apply_patch(seed_lines, code)
      patch_ok <- isTRUE(pr$ok); patch_reason <- pr$reason
      if (patch_ok) writeLines(pr$lines, file.path(run_dir, "candidate.R"))
      else writeLines(sprintf("stop('patch failed: %s')", gsub("'", "", pr$reason)),
                      file.path(run_dir, "candidate.R"))
    }
  } else {
    writeLines(code, file.path(run_dir, "candidate.R"))
  }

  list(ok = resp$ok, rate_limited = isTRUE(resp$rate_limited),
       candidate = file.path(run_dir, "candidate.R"),
       output_mode = omode, patch_ok = patch_ok, patch_reason = patch_reason,
       prompt_tokens = resp$prompt_tokens, out_tokens = resp$out_tokens,
       total_tokens = sum(c(resp$prompt_tokens, resp$out_tokens), na.rm = TRUE),
       time_sec = elapsed)
}

`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
