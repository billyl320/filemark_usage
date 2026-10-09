#!/usr/bin/env Rscript
# case_sonnet.R: qualitative case analysis of Claude Sonnet's correctness difference
# (referee comments R1.6 and R3.5; revision R1). Classifies every discordant pair
# (exactly one arm correct under strict scoring) by mechanism, and tests the
# "tunnel vision" hypothesis directly: a failing edit-block answer that edits lines
# outside the requested locations, or omits requested changes.
#
#   Rscript R/case_sonnet.R
#
# Writes results/case_sonnet.csv (one row per failing run of a discordant pair).

setwd(normalizePath("."))
source("R/json_min.R"); source("R/apply_patch.R")
d <- read.csv("results/results_main_agentic.csv", stringsAsFactors = FALSE)
l <- read.csv("results/rescore_lenient_main.csv", stringsAsFactors = FALSE)
s <- d[d$model == "claude-sonnet", ]
s$lenient <- l$run_status[match(s$run_id, l$run_id)]
key <- c("task_id", "tier", "rep")
p <- merge(s[s$arm == "control", c(key, "run_id", "run_status", "reason", "lenient")],
           s[s$arm == "treatment", c(key, "run_id", "run_status", "reason", "lenient")], by = key, suffixes = c(".c", ".t"))
disc <- p[(p$run_status.c == "correct") != (p$run_status.t == "correct"), ]

blocks_of <- function(txt) {      # every SEARCH text in the whole response
  L <- strsplit(txt, "\n", fixed = TRUE)[[1]]; out <- list(); i <- 1
  while (i <= length(L)) {
    if (grepl("^\\s*<{7}\\s*SEARCH", L[i])) { j <- i + 1; srch <- character(0)
      while (j <= length(L) && !grepl("^\\s*={7}", L[j])) { srch <- c(srch, L[j]); j <- j + 1 }
      out[[length(out) + 1]] <- srch; i <- j } else i <- i + 1 }
  out
}

rows <- lapply(seq_len(nrow(disc)), function(k) {
  r <- disc[k, ]; failing_arm <- if (r$run_status.c == "correct") "treatment" else "control"
  id <- if (failing_arm == "treatment") r$run_id.t else r$run_id.c
  strict <- if (failing_arm == "treatment") r$run_status.t else r$run_status.c
  lenient <- if (failing_arm == "treatment") r$lenient.t else r$lenient.c
  reason <- if (failing_arm == "treatment") r$reason.t else r$reason.c
  j <- json_parse(paste(readLines(file.path("results/runs", id, "response_raw.txt"), warn = FALSE), collapse = "\n"))
  txt <- j$result; nf <- sum(grepl("^\\s*```", strsplit(txt, "\n", fixed = TRUE)[[1]]))
  ch <- json_read_file(file.path("tasks", r$task_id, "changes.json"))$changes
  edit_block <- grepl("__editblock", id, fixed = TRUE)
  outside <- omitted <- NA
  if (edit_block) {
    seed <- readLines(file.path("tasks", r$task_id, "seed.R"), warn = FALSE)
    req <- unlist(lapply(ch, function(c) c$start_line:c$end_line))
    st <- trimws(seed)
    hit_lines <- lapply(blocks_of(txt), function(b) {   # every seed line the SEARCH text spans
      b <- trimws(b); n <- length(b); if (!n) return(integer(0))
      starts <- which(st == b[1])
      starts <- starts[vapply(starts, function(a) a + n - 1 <= length(st) && all(st[a:(a + n - 1)] == b), TRUE)]
      unlist(lapply(starts, function(a) a:(a + n - 1))) })
    outside <- sum(vapply(hit_lines, function(h) length(h) > 0 && !any(h %in% req), TRUE))
    omitted <- sum(!vapply(req, function(ln) any(vapply(hit_lines, function(h) ln %in% h, TRUE)), TRUE))
  }
  mech <- if (identical(strict, "runs_fail") && identical(lenient, "correct")) "extraction loss (later fences dropped)"
          else if (grepl("infl_idx", reason)) "wording: 'row index' read as row names" else "other"
  data.frame(task_id = r$task_id, tier = r$tier, rep = r$rep, failing_arm = failing_arm, run_id = id,
             strict = strict, lenient = lenient, n_fences = nf, edits_outside_requested = outside,
             requested_changes_omitted = omitted, failing_checks = reason, mechanism = mech, stringsAsFactors = FALSE)
})
out <- do.call(rbind, rows)
write.csv(out, "results/case_sonnet.csv", row.names = FALSE)
cat(sprintf("Sonnet discordant pairs: %d (treatment fails in %d, control fails in %d)\n", nrow(out),
            sum(out$failing_arm == "treatment"), sum(out$failing_arm == "control")))
print(table(out$mechanism, out$failing_arm))
eb <- out[!is.na(out$edits_outside_requested), ]
cat(sprintf("edit-block failures: %d | with any edit outside the requested lines: %d | with any requested change omitted from the response: %d\n",
            nrow(eb), sum(eb$edits_outside_requested > 0), sum(eb$requested_changes_omitted > 0)))
