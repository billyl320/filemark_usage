#!/usr/bin/env Rscript
# build_agentic_main.R — assemble the swapped-design main dataset:
#   T1-T3: full-rewrite contract rows from the original experiment
#   T4-T6: edit-block (agentic) contract rows from the replication
# Writes results/results_main_agentic.csv (the paper's primary dataset).
# The original function-patch T4-T6 rows remain in results_local/claude.csv
# and are reported in the paper's appendix. Base R only.

setwd(normalizePath("."))

lo <- read.csv("results/results_local.csv",  stringsAsFactors = FALSE)
cl <- read.csv("results/results_claude.csv", stringsAsFactors = FALSE)
small <- rbind(lo[lo$tier %in% c("T1", "T2", "T3"), ],
               cl[cl$tier %in% c("T1", "T2", "T3"), ])
eb <- rbind(read.csv("results/results_local_editblock.csv",  stringsAsFactors = FALSE),
            read.csv("results/results_claude_editblock.csv", stringsAsFactors = FALSE))
stopifnot(all(eb$tier %in% c("T4", "T5", "T6")))
m <- rbind(small, eb)

# integrity: full factorial, no dupes
stopifnot(nrow(m) == 6552,
          length(unique(m$model)) == 7,
          length(unique(m$task_id)) == 36,
          !any(duplicated(m$run_id)))
cells <- table(m$model, m$arm)
stopifnot(all(cells == 468))

write.csv(m, "results/results_main_agentic.csv", row.names = FALSE)
cat(sprintf("Wrote results/results_main_agentic.csv: %d rows (T1-T3 full rewrite: %d, T4-T6 edit block: %d)\n",
            nrow(m), nrow(small), nrow(eb)))
