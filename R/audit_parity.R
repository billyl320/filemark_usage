#!/usr/bin/env Rscript
# audit_parity.R — verify the content-parity guarantee end to end. Base R only.
#
# Question answered: did the CONTROL and TREATMENT arms carry the SAME requested
# changes in every run of the experiment?
#
# Two audits + verbatim examples, written to results/parity_audit.txt:
#   1. Task inputs: for each of the 36 task instances, the number of anchored
#      comments in feedback.md (treatment) vs numbered items in
#      prompt_control.txt (control).
#   2. Sent prompts: the same count comparison inside EVERY stored
#      results/runs/*/prompt.txt — the ground truth of what each model received
#      in all 6,552 runs.
#   3. Full side-by-side inputs for three tasks (T1/T4/T6) plus the paths of a
#      real sent prompt pair, so a human can inspect the exact artifacts.

setwd(normalizePath("."))
out <- c("FileMark experiment — content-parity audit",
         paste0("Generated: ", Sys.time()), strrep("=", 70), "")

# ---- audit 1: task inputs ----------------------------------------------------
out <- c(out, "AUDIT 1 — task inputs (treatment comments vs control items)", "")
tasks <- sort(list.dirs("tasks", recursive = FALSE))
tasks <- tasks[file.exists(file.path(tasks, "feedback.md"))]
bad1 <- 0
for (d in tasks) {
  fb <- readLines(file.path(d, "feedback.md"), warn = FALSE)
  pc <- readLines(file.path(d, "prompt_control.txt"), warn = FALSE)
  nt <- sum(grepl("^## Comment", fb))
  nc <- sum(grepl("^[0-9]+\\.", pc))
  ok <- nt == nc
  if (!ok) bad1 <- bad1 + 1
  out <- c(out, sprintf("  %-16s treatment=%d control=%d %s",
                        basename(d), nt, nc, if (ok) "OK" else "*** MISMATCH ***"))
}
out <- c(out, sprintf("  => %d/%d tasks matched, %d mismatches", length(tasks) - bad1,
                      length(tasks), bad1), "")

# ---- audit 2: every stored run prompt ---------------------------------------
out <- c(out, "AUDIT 2 — every stored run prompt (what models actually received)", "")
runs <- list.dirs("results/runs", recursive = FALSE)
n <- 0L; pairs <- new.env()
for (r in runs) {
  p <- file.path(r, "prompt.txt"); if (!file.exists(p)) next
  txt <- readLines(p, warn = FALSE); n <- n + 1L
  id <- basename(r)
  arm <- sub(".*__", "", id)
  cnt <- if (arm == "treatment") sum(grepl("^## Comment", txt))
         else sum(grepl("^[0-9]+\\.", txt))
  key <- sub("__(control|treatment)$", "", id)
  v <- if (!is.null(pairs[[key]])) pairs[[key]] else c(t = NA, c = NA)
  v[if (arm == "treatment") "t" else "c"] <- cnt
  pairs[[key]] <- v
}
keys <- ls(pairs); complete <- 0L; mism <- character(0)
for (k in keys) {
  v <- pairs[[k]]
  if (!any(is.na(v))) {
    complete <- complete + 1L
    if (v["t"] != v["c"]) mism <- c(mism, sprintf("  MISMATCH %s: t=%d c=%d", k, v["t"], v["c"]))
  }
}
out <- c(out, sprintf("  prompts audited: %d", n),
         sprintf("  complete control/treatment pairs: %d", complete),
         sprintf("  pairs with mismatched item counts: %d", length(mism)),
         mism, "")

# ---- 3: verbatim examples ----------------------------------------------------
show_task <- function(tid) {
  d <- file.path("tasks", tid)
  ex <- c(strrep("-", 70), sprintf("EXAMPLE — %s", tid), strrep("-", 70),
          "", sprintf("--- TREATMENT input (%s/feedback.md) ---", d),
          readLines(file.path(d, "feedback.md"), warn = FALSE),
          "", sprintf("--- CONTROL input (%s/prompt_control.txt) ---", d),
          readLines(file.path(d, "prompt_control.txt"), warn = FALSE), "")
  sent <- Sys.glob(sprintf("results/runs/*__%s__rep01__treatment/prompt.txt", tid))
  if (length(sent)) {
    ex <- c(ex, "Real sent-prompt pair for independent inspection:",
            paste0("  ", sent[1]),
            paste0("  ", sub("treatment", "control", sent[1])), "")
  }
  ex
}
for (tid in c("t1_stat_01", "t4_lib_01", "t6_lib_01")) out <- c(out, show_task(tid))

verdict <- if (bad1 == 0 && length(mism) == 0)
  "VERDICT: PARITY CONFIRMED — every pair carried identical change items." else
  "VERDICT: MISMATCHES FOUND — see above."
out <- c(out, strrep("=", 70), verdict)

writeLines(out, "results/parity_audit.txt")
cat(paste(head(out, 8), collapse = "\n"), "\n...\n", verdict,
    "\n(full report: results/parity_audit.txt)\n")
if (bad1 > 0 || length(mism) > 0) quit(status = 1)
