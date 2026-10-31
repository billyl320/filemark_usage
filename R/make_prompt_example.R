#!/usr/bin/env Rscript
# make_prompt_example.R: the paired-prompt example for referee comment R3.1
# (revision R1), and the misplaced-anchor excerpt for comment R3.4 (FileMark round 4). Extracts, from the STORED prompts, the part both arms share and the
# part that differs, so the paper shows the prompts exactly as sent (nothing retyped).
#
#   Rscript R/make_prompt_example.R
#
# Writes results/prompt_example/ (verbatim text files + MANIFEST.txt). Checks that
# shared prefix + tail rebuilds each stored prompt byte-for-byte, and that the prompt
# is identical across all seven models (a prompt depends only on task, arm, contract).

setwd(normalizePath("."))
source("R/json_min.R")
OUT <- "results/prompt_example"
dir.create(OUT, showWarnings = FALSE, recursive = TRUE)

sha256 <- function(f) sub(" .*", "", system2("sha256sum", shQuote(f), stdout = TRUE))
MODELS <- c("claude_sonnet", "claude_opus", "qwen3_coder_30b", "qwen2_5_coder_14b",
            "llama3_1_latest", "gemma3_27b", "gemma4_26b")
log <- character(0)
note <- function(...) { s <- sprintf(...); log <<- c(log, s); cat(s, "\n") }

example <- function(task, suffix) {
  src <- sprintf("results/runs/claude_sonnet__%s__rep01__%s%s/prompt.txt", task, c("control", "treatment"), suffix)
  names(src) <- c("control", "treatment")
  ctl <- readLines(src["control"], warn = FALSE); trt <- readLines(src["treatment"], warn = FALSE)
  n <- min(length(ctl), length(trt))
  first_diff <- which(ctl[seq_len(n)] != trt[seq_len(n)])[1]
  prefix <- ctl[seq_len(first_diff - 1)]
  tails <- list(control = ctl[first_diff:length(ctl)], treatment = trt[first_diff:length(trt)])
  files <- c(shared_prefix = sprintf("%s/%s_shared_prefix.txt", OUT, task),
             control_tail = sprintf("%s/%s_control_tail.txt", OUT, task),
             treatment_tail = sprintf("%s/%s_treatment_tail.txt", OUT, task))
  writeLines(prefix, files["shared_prefix"])
  writeLines(tails$control, files["control_tail"]); writeLines(tails$treatment, files["treatment_tail"])
  note("## %s%s", task, suffix)
  note("shared prefix: prompt lines 1-%d (identical in both arms)", first_diff - 1)
  for (a in c("control", "treatment")) {
    rebuilt <- tempfile(); writeLines(c(prefix, tails[[a]]), rebuilt)
    ok <- unname(tools::md5sum(rebuilt) == tools::md5sum(src[a]))
    note("%s tail: prompt lines %d-%d; prefix + tail rebuilds %s byte-for-byte: %s",
         a, first_diff, first_diff + length(tails[[a]]) - 1, src[a], if (ok) "YES" else "NO")
    if (!ok) stop("reconstruction failed for ", src[a])
    others <- sprintf("results/runs/%s__%s__rep01__%s%s/prompt.txt", MODELS, task, a, suffix)
    same <- vapply(others, function(f) file.exists(f) && unname(tools::md5sum(f) == tools::md5sum(src[a])), logical(1))
    note("%s prompt identical across all %d models: %s", a, length(MODELS), if (all(same)) "YES" else "NO")
    note("source %s sha256 %s", src[a], sha256(src[a]))
  }
  for (k in names(files)) note("extract %s sha256 %s", files[k], sha256(files[k]))
  invisible(list(prefix = prefix, tails = tails))
}

# main-text example: T4, edit-block contract (the main experiment's large-tier contract)
example("t4_lib_01", "__editblock")

# the original code: the flawed lines with their seed line numbers, and the change list
ch <- json_read_file("tasks/t4_lib_01/changes.json")
seed <- readLines("tasks/t4_lib_01/seed.R", warn = FALSE)
flawed <- unlist(lapply(ch$changes, function(c) sprintf("%4d  %s", c$start_line:c$end_line,
                                                         seed[c$start_line:c$end_line])))
writeLines(flawed, file.path(OUT, "t4_lib_01_flawed_lines.txt"))
raw_changes <- readLines("tasks/t4_lib_01/changes.json", warn = FALSE)
writeLines(raw_changes, file.path(OUT, "t4_lib_01_changes.json.txt"))
note("t4_lib_01 flawed lines: %s", paste(vapply(ch$changes, function(c) c$start_line, numeric(1)), collapse = ", "))

# appendix example printed complete: a small library task (T2, full-rewrite contract)
example("t2_lib_01", "")

# the misplaced-anchor example (FileMark round 4, 2026-10-31, comment 10): where each arm puts
# the anchor of comment 1 of t4_lib_01. The anchor lines come from tasks/t4_lib_01/arms_meta.json
# (written by R/gen_arms.R) and are checked against the line label and quoted line of comment 1
# in each arm's stored input. The excerpt shows the flawed function, the next function's header,
# and the driver up to the call (seed lines 34-41 and 162-167).
meta <- json_read_file("tasks/t4_lib_01/arms_meta.json"); a1 <- meta$anchors[[1]]
arm_file <- c(accurate = "feedback.md", off5 = "arm_off5.md", caller = "arm_caller.md", "return" = "arm_symptom.md")
arm_line <- c(accurate = a1$flawed_line, off5 = a1$off5_line, caller = a1$caller_line, "return" = a1$symptom_line)
for (k in names(arm_file)) {
  md <- readLines(file.path("tasks/t4_lib_01", arm_file[[k]]), warn = FALSE)
  h <- grep("^## Comment 1 \\(line ", md)[1]
  lab <- as.integer(sub("^## Comment 1 \\(line ([0-9]+)\\)$", "\\1", md[h]))
  quoted <- md[h + 4]
  if (lab != arm_line[[k]] || trimws(quoted) != trimws(seed[lab])) stop("anchor check failed for ", k)
  note("t4_lib_01 comment 1, %s anchor: line %d, quoted line matches seed: YES", k, lab)
}
lab_of <- c("accurate anchor (main treatment)", "anchor 5 lines off", "caller line", "return line")
names(lab_of) <- as.character(unname(arm_line))
show <- c(34:41, 162:167)
excerpt <- data.frame(line = show, code = seed[show], anchor = ifelse(as.character(show) %in% names(lab_of), lab_of[as.character(show)], ""),
                      stringsAsFactors = FALSE)
write.table(excerpt, file.path(OUT, "t4_lib_01_anchor_excerpt.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)
note("t4_lib_01 anchor excerpt: seed lines 34-41 and 162-167; feedback text of comment 1: %s", ch$changes[[1]]$feedback)
note("extract %s sha256 %s", file.path(OUT, "t4_lib_01_anchor_excerpt.tsv"), sha256(file.path(OUT, "t4_lib_01_anchor_excerpt.tsv")))

note("distinct prompts in results/runs: %s", system2("bash", c("-c", shQuote(
  "find results/runs -maxdepth 2 -name prompt.txt -print0 | xargs -0 md5sum | cut -d' ' -f1 | sort -u | wc -l")),
  stdout = TRUE))
writeLines(c("# Paired-prompt example (R3.1), generated by R/make_prompt_example.R", "", log),
           file.path(OUT, "MANIFEST.txt"))
cat("wrote", OUT, "\n")
