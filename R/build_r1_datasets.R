#!/usr/bin/env Rscript
# build_r1_datasets.R: corrected analysis datasets for revision R1 (docs/REVISION_R1.md,
# local re-run). Rows of the local cells damaged by the 4,096-token context window are
# replaced, as whole cells, by their __ctx32k re-runs; every other row is kept exactly as
# recorded. Adds `source` (original or rerun_ctx32k) and `orig_run_id`. The original CSVs
# are only read; the outputs are new files.
#
#   Rscript R/build_r1_datasets.R            # requires every damaged cell to be complete
#   Rscript R/build_r1_datasets.R --partial  # coverage report while the re-run runs; writes nothing
#
# Writes results/results_main_agentic_r1.csv (6,552 rows) and results/results_patch_r1.csv
# (3,276 rows, the function-patch wave: T4-T6 of results_local.csv + results_claude.csv).

#   Rscript R/build_r1_datasets.R --lenient-tables
#     after the lenient re-score of the re-run rows: writes results/rescore_lenient_{main,patch}_r1.csv,
#     the lenient outcome of every row of each corrected dataset (original rows from
#     rescore_lenient_{main,patch}.csv, re-run rows from rescore_lenient_ctx32k_*.csv).

args <- commandArgs(trailingOnly = TRUE)
partial <- "--partial" %in% args
setwd(normalizePath("."))
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)

if ("--lenient-tables" %in% args) {
  rr_len <- c("results/rescore_lenient_ctx32k_editblock.csv", "results/rescore_lenient_ctx32k_local.csv")
  if (!all(file.exists(rr_len))) stop("lenient re-score of the re-run rows is missing: ", paste(rr_len[!file.exists(rr_len)], collapse = ", "))
  pool <- do.call(rbind, lapply(c("results/rescore_lenient_main.csv", "results/rescore_lenient_patch.csv", rr_len), rd))
  pool <- pool[!duplicated(pool$run_id), ]
  for (w in c("main", "patch")) {
    ds <- rd(if (w == "main") "results/results_main_agentic_r1.csv" else "results/results_patch_r1.csv")
    out <- pool[match(ds$run_id, pool$run_id), ]
    if (anyNA(out$run_id)) stop(w, ": ", sum(is.na(out$run_id)), " rows have no lenient outcome")
    write.csv(out, sprintf("results/rescore_lenient_%s_r1.csv", w), row.names = FALSE)
    cat(sprintf("wrote results/rescore_lenient_%s_r1.csv (%d rows, %d differ from strict)\n", w, nrow(out),
                sum(out$differs_from_strict %in% c(TRUE, "TRUE"))))
  }
  quit(save = "no", status = 0)
}

# damaged cells (docs/REVISION_R1.md): every local T5-T6 cell, T4 for all local models but
# qwen2.5-coder, and gemma4 on T1-T3
damaged <- function(d) d$provider == "ollama" & (d$tier %in% c("T5", "T6") |
  (d$tier == "T4" & d$model != "qwen2.5-coder:14b") | (d$model == "gemma4:26b" & d$tier %in% c("T1", "T2", "T3")))

main <- rd("results/results_main_agentic.csv")
patch <- rbind(rd("results/results_local.csv"), rd("results/results_claude.csv"))
patch <- patch[patch$tier %in% c("T4", "T5", "T6"), ]          # as R/appendix_patch_stats.R
rr_files <- c("results/results_local_editblock_ctx32k.csv", "results/results_local_ctx32k.csv")
rr <- do.call(rbind, lapply(rr_files[file.exists(rr_files)], rd))
if (any(duplicated(rr$run_id))) stop("duplicate run_id in the re-run CSVs")
rr$orig_run_id <- sub("__ctx32k$", "", rr$run_id)
key <- c("model", "task_id", "rep", "arm", "tier")

assemble <- function(o, wave) {
  if (any(duplicated(o$run_id))) stop(wave, ": duplicate run_id in the original rows")
  dm <- damaged(o)
  m <- match(o$run_id[dm], rr$orig_run_id)
  have <- !is.na(m)
  if (any(have)) {                                           # replacements must be the same cell
    a <- o[dm, key][have, ]; b <- rr[m[have], key]
    if (!isTRUE(all.equal(a, b, check.attributes = FALSE))) stop(wave, ": re-run rows do not match their cells")
  }
  cov <- aggregate(cbind(damaged = 1, rerun = have) ~ model + tier, data.frame(o[dm, c("model", "tier")], have = have), sum)
  cov$missing <- cov$damaged - cov$rerun
  cat(sprintf("%s: %d rows, %d in damaged cells, %d re-run so far, %d missing\n",
              wave, nrow(o), sum(dm), sum(have), sum(!have)))
  if (!partial && any(!have)) { print(cov[cov$missing > 0, ], row.names = FALSE); stop(wave, ": re-run incomplete") }
  keep <- o[!dm, ]; keep$source <- "original"; keep$orig_run_id <- keep$run_id
  new <- rr[m[have], ]; new$source <- rep("rerun_ctx32k", nrow(new))
  out <- rbind(keep, new[, names(keep)])
  if (any(duplicated(out[, c("model", "task_id", "rep", "arm")]))) stop(wave, ": a cell appears twice")
  list(data = out[order(out$model, out$tier, out$task_id, out$rep, out$arm), ], coverage = cov,
       used = rr$run_id[m[have]])
}

a_main <- assemble(main, "main design")
a_patch <- assemble(patch, "function-patch wave")
unused <- setdiff(rr$run_id, c(a_main$used, a_patch$used))
if (length(unused)) stop(length(unused), " re-run rows match no damaged original row, e.g. ", unused[1])

if (partial) {
  cat("\ncoverage of damaged cells (rows re-run so far):\n")
  cv <- rbind(cbind(wave = "main", a_main$coverage), cbind(wave = "patch", a_patch$coverage))
  print(cv[order(cv$wave, cv$model, cv$tier), ], row.names = FALSE)
  quit(save = "no", status = 0)
}
stopifnot(nrow(a_main$data) == 6552, nrow(a_patch$data) == 3276)
write.csv(a_main$data, "results/results_main_agentic_r1.csv", row.names = FALSE)
write.csv(a_patch$data, "results/results_patch_r1.csv", row.names = FALSE)
cat("wrote results/results_main_agentic_r1.csv (", table(a_main$data$source), ") and results/results_patch_r1.csv (",
    table(a_patch$data$source), ") [original, rerun_ctx32k]\n")
