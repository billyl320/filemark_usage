# score.R — score one candidate script:
#   (1) constraint adherence (base R only)
#   (2) run_status via the sandboxed candidate runner + task validator
#
# Depends on json_min.R (sourced by caller) and config.R for timeouts.

# Packages shipped with R (priority "base"): "base R only" means nothing outside these.
BASE_PKGS <- c("base", "compiler", "datasets", "graphics", "grDevices", "grid",
               "methods", "parallel", "splines", "stats", "stats4", "tcltk",
               "tools", "utils")

check_constraints <- function(candidate_path) {
  code <- readLines(candidate_path, warn = FALSE)
  code <- code[!grepl("^\\s*#", code)]          # drop full-line comments
  txt <- paste(code, collapse = "\n")
  viol <- character(0)

  # library(pkg) / require(pkg)
  m <- regmatches(txt, gregexpr("(?:library|require)\\s*\\(\\s*[\"']?([A-Za-z][A-Za-z0-9._]*)",
                                txt, perl = TRUE))[[1]]
  if (length(m)) {
    pkgs <- sub(".*\\(\\s*[\"']?", "", m)
    bad <- setdiff(unique(pkgs), BASE_PKGS)
    if (length(bad)) viol <- c(viol, paste0("library/require: ", paste(bad, collapse = ", ")))
  }

  # pkg::fn  /  pkg:::fn
  m2 <- regmatches(txt, gregexpr("([A-Za-z][A-Za-z0-9._]*)\\s*:::?", txt, perl = TRUE))[[1]]
  if (length(m2)) {
    pkgs2 <- sub("\\s*:::?$", "", m2)
    bad2 <- setdiff(unique(pkgs2), BASE_PKGS)
    if (length(bad2)) viol <- c(viol, paste0("namespace ::: ", paste(bad2, collapse = ", ")))
  }

  if (length(viol)) list(ok = FALSE, reason = paste(viol, collapse = "; "))
  else list(ok = TRUE, reason = "base R only")
}

# Run the candidate in a sandbox and apply the task validator.
# Returns list(run_status, reason).
score_run_status <- function(candidate_path, validate_path, timeout_s = VALIDATE_TIMEOUT_S) {
  out_json <- tempfile(fileext = ".json"); on.exit(unlink(out_json), add = TRUE)
  runner <- file.path("R", "run_candidate.R")
  system2("Rscript", c(runner, shQuote(candidate_path), shQuote(validate_path),
                       shQuote(out_json), as.character(timeout_s)),
          stdout = NULL, stderr = NULL)
  if (!file.exists(out_json)) return(list(run_status = "error", reason = "runner produced no output",
                                          n_pass = 0, n_total = 0, score = 0))
  res <- tryCatch(json_read_file(out_json), error = function(e) NULL)
  if (is.null(res) || is.null(res$run_status))
    return(list(run_status = "error", reason = "unparseable runner output",
                n_pass = 0, n_total = 0, score = 0))
  list(run_status = res$run_status, reason = res$reason %||% "",
       n_pass = res$n_pass %||% 0, n_total = res$n_total %||% 0, score = res$score %||% 0)
}
