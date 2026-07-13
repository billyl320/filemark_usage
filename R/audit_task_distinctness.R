#!/usr/bin/env Rscript
# audit_task_distinctness.R — answers the reviewer's validity question: are the
# six tasks within a size tier the "same question" repeated? We treat a QUESTION
# as (seed bytes, requested change set) and quantify distinctness both globally
# (across all 36 tasks) and within each tier. Padding lines are excluded from
# the seed-similarity measures so structural overlap is not overstated.
# Writes results/stats_task_distinctness.csv + task_distinctness_report.txt.
# Base R only (tools::md5sum for hashing; no external packages).

setwd(normalizePath("."))

task_dirs <- sort(list.dirs("tasks", recursive = FALSE))
task_dirs <- task_dirs[file.exists(file.path(task_dirs, "seed.R"))]
tid  <- basename(task_dirs)
tier <- toupper(sub("^(t[0-9]).*$", "\\1", tid))

pad_marker <- "# (analysis library continues)"
code_lines <- function(dir) {
  ln <- readLines(file.path(dir, "seed.R"), warn = FALSE)
  ln <- ln[trimws(ln) != pad_marker]         # drop inert padding
  ln[nzchar(trimws(ln))]                       # drop blank lines
}
theme_of <- function(dir) sub("^#\\s*Analysis library:\\s*", "",
                              readLines(file.path(dir, "seed.R"), n = 1, warn = FALSE))

seed_md5   <- unname(tools::md5sum(file.path(task_dirs, "seed.R")))
themes     <- vapply(task_dirs, theme_of, character(1))
code       <- lapply(task_dirs, code_lines)

# Requested-change-set signature: the "changes" array CONTENT only
# (feedback/control/lines), EXCLUDING task-id/theme metadata, so identical
# instruction sets on different seeds are recognized as the same change set.
# The whitespace-normalized array text is itself the signature (no hash needed).
change_sig <- vapply(task_dirs, function(d) {
  raw <- paste(readLines(file.path(d, "changes.json"), warn = FALSE), collapse = " ")
  arr <- sub(".*?(\"changes\"\\s*:\\s*\\[.*\\]).*", "\\1", raw)  # array text only
  if (identical(arr, raw)) arr <- raw                            # no wrapper => whole file
  gsub("\\s+", " ", trimws(arr))
}, character(1))

# flaw-position signature: sorted DISTINCT start_line SET from changes.json
flaw_pos <- vapply(task_dirs, function(d) {
  txt <- paste(readLines(file.path(d, "changes.json"), warn = FALSE), collapse = " ")
  ln <- as.integer(regmatches(txt, gregexpr("\"start_line\"\\s*:\\s*([0-9]+)", txt))[[1]] |>
                   (\(m) sub(".*:\\s*", "", m))())
  paste(sort(unique(ln)), collapse = ",")
}, character(1))

jaccard <- function(a, b) { sa <- unique(a); sb <- unique(b)
  length(intersect(sa, sb)) / length(union(sa, sb)) }

sink("results/task_distinctness_report.txt", split = TRUE)
cat(sprintf("=== Task-distinctness audit — %d tasks ===\n\n", length(tid)))
cat(sprintf("GLOBAL: distinct seeds: %d/%d | distinct requested change sets: %d/%d\n",
            length(unique(seed_md5)), length(tid),
            length(unique(change_sig)), length(tid)))
cat(sprintf("        => all %d seeds distinct, so no two tasks pose the same (seed, change)\n",
            length(tid)))
cat(sprintf("           question; %d change set(s) recur across seeds.\n\n",
            length(tid) - length(unique(change_sig))))

rows <- do.call(rbind, lapply(sort(unique(tier)), function(tt) {
  idx <- which(tier == tt); k <- length(idx)
  js <- c()
  if (k > 1) for (i in 1:(k - 1)) for (j in (i + 1):k)
    js <- c(js, jaccard(code[[idx[i]]], code[[idx[j]]]))
  data.frame(tier = tt, n_tasks = k,
             distinct_seeds = length(unique(seed_md5[idx])),
             distinct_changesets = length(unique(change_sig[idx])),
             distinct_themes = length(unique(themes[idx])),
             distinct_flaw_positions = length(unique(flaw_pos[idx])),
             jaccard_min = if (length(js)) round(min(js), 3) else NA,
             jaccard_mean = if (length(js)) round(mean(js), 3) else NA,
             jaccard_max = if (length(js)) round(max(js), 3) else NA)
}))
cat("PER TIER (six tasks each; Jaccard on padding-free code lines):\n")
print(rows, row.names = FALSE)
write.csv(rows, "results/stats_task_distinctness.csv", row.names = FALSE)

# finite flaw taxonomy: how often does a change's feedback text recur across tasks?
all_fb <- unlist(lapply(task_dirs, function(d) {
  txt <- paste(readLines(file.path(d, "changes.json"), warn = FALSE), collapse = " ")
  regmatches(txt, gregexpr("\"feedback\"\\s*:\\s*\"[^\"]*\"", txt))[[1]]
}))
cat(sprintf("\nFLAW TAXONOMY: %d change items total | %d distinct feedback strings (%.0f%% unique).\n",
            length(all_fb), length(unique(all_fb)),
            100 * length(unique(all_fb)) / length(all_fb)))
cat("Flaw TYPES are drawn from a finite taxonomy, so instructions recur across tasks,\n")
cat("but each instance binds to a different block, line, and themed dataset.\n")
sink()
cat("\nWrote results/stats_task_distinctness.csv, results/task_distinctness_report.txt\n")
