# analysis_common.R — shared loaders/derivations for power, analysis, figures.
# Base R only.

load_results <- function(path = NULL) {
  # explicit path if it exists; otherwise auto-discover (parallel local+claude CSVs)
  files <- if (!is.null(path) && nzchar(path) && file.exists(path)) path
           else Filter(file.exists, c("results/results_local.csv",
                                      "results/results_claude.csv", "results/results.csv"))
  if (!length(files)) stop("load_results: no results CSV found")
  dl <- lapply(files, function(f) read.csv(f, stringsAsFactors = FALSE))
  # robust rbind: align on the union of columns (tolerate schema drift across files)
  allcols <- Reduce(union, lapply(dl, names))
  dl <- lapply(dl, function(x) { x[setdiff(allcols, names(x))] <- NA; x[allcols] })
  d <- do.call(rbind, dl)
  # derived outcomes
  d$correct       <- as.integer(d$run_status == "correct")
  d$runs          <- as.integer(d$run_status != "error")
  d$is_error      <- as.integer(d$run_status == "error")
  d$score         <- suppressWarnings(as.numeric(d$score))   # partial-credit fraction
  d$arm           <- factor(d$arm, levels = c("control", "treatment"))
  d$model         <- factor(d$model)
  d$total_tokens  <- suppressWarnings(as.numeric(d$total_tokens))
  d$constraint_ok <- as.logical(d$constraint_ok)
  tl <- c("T1", "T2", "T3", "T4", "T5", "T6")
  if (!is.null(d$tier)) d$tier <- factor(d$tier, levels = tl[tl %in% unique(d$tier)], ordered = TRUE)
  d
}

# Build a paired (control vs treatment) frame keyed by model x task_id x rep.
make_pairs <- function(d) {
  key <- with(d, paste(model, task_id, rep, sep = "||"))
  d$.key <- key
  ctrl <- d[d$arm == "control", ]
  trt  <- d[d$arm == "treatment", ]
  m <- merge(ctrl, trt, by = ".key", suffixes = c(".c", ".t"))
  data.frame(
    model        = m$model.c,
    task_id      = m$task_id.c,
    tier         = if (!is.null(m$tier.c)) m$tier.c else NA,
    rep          = m$rep.c,
    correct_c    = m$correct.c,    correct_t    = m$correct.t,
    score_c      = m$score.c,      score_t      = m$score.t,
    runs_c       = m$runs.c,       runs_t       = m$runs.t,
    tokens_c     = m$total_tokens.c, tokens_t   = m$total_tokens.t,
    constraint_c = m$constraint_ok.c, constraint_t = m$constraint_ok.t,
    stringsAsFactors = FALSE
  )
}

# Wilson-ish normal-approx CI for a proportion (base R).
prop_ci <- function(x, n, z = 1.96) {
  if (n == 0) return(c(NA, NA))
  p <- x / n
  se <- sqrt(p * (1 - p) / n)
  c(max(0, p - z * se), min(1, p + z * se))
}
