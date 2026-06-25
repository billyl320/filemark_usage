#!/usr/bin/env Rscript
# synth_check.R — END-TO-END PIPELINE DRY RUN ON SYNTHETIC DATA.
# Fabricates a results.csv with the exact harness schema and drives the entire
# downstream pipeline (power -> analyze -> figures -> LaTeX) in a throwaway
# sandbox, BEFORE any real model is called. Nothing here touches real results/.

set.seed(20260624)
proj <- normalizePath(".")
source(file.path(proj, "R/config.R"))

# ---- sandbox ---------------------------------------------------------------
sb <- file.path(tempdir(), paste0("synthcheck_", as.integer(runif(1, 1, 1e6))))
dir.create(file.path(sb, "R"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(sb, "results"), showWarnings = FALSE)
invisible(file.copy(list.files(file.path(proj, "R"), full.names = TRUE), file.path(sb, "R")))

# ---- fabricate results.csv -------------------------------------------------
models <- vapply(MODELS, function(m) m$name, character(1))
provider <- setNames(vapply(MODELS, function(m) m$provider, character(1)), models)
tiers <- TIER_LEVELS
# 4 tasks per tier
tasks <- as.vector(outer(tiers, 1:4, function(a, b) sprintf("%s_task_%02d", a, b)))
task_tier <- setNames(sub("_task_.*$", "", tasks), tasks)
ttype <- setNames(sample(c("stat", "ml", "pipeline", "library"), length(tasks), replace = TRUE), tasks)
reps <- 1:4

# per-model baseline control correctness; treatment gets a modest boost that GROWS with tier
base_ctrl <- setNames(runif(length(models), 0.45, 0.80), models)
boost     <- setNames(runif(length(models), 0.03, 0.12), models)
tier_gain <- setNames(seq(0, 0.20, length.out = length(tiers)), tiers)  # arm x tier signal

rows <- list()
for (mm in models) for (tk in tasks) for (rp in reps) for (aa in ARMS) {
  tt <- task_tier[tk]
  pscore_ctrl <- min(0.97, base_ctrl[mm])
  pscore <- min(0.99, pscore_ctrl + (if (aa == "treatment") boost[mm] + tier_gain[tt] else 0))
  score <- max(0, min(1, rnorm(1, pscore, 0.12)))
  u <- runif(1)
  status <- if (u < 0.05) "error" else if (score > 0.999) "correct" else "runs_fail"
  if (status == "error") score <- 0
  npass <- round(score * 5); ntot <- 5
  tok <- round(rnorm(1, mean = 400 + (if (aa == "treatment") 120 else 0), sd = 80))  # FileMark costs more
  ts <- format(Sys.time() - runif(1, 0, 5 * 86400), "%Y-%m-%d %H:%M:%S%z")
  rows[[length(rows) + 1L]] <- data.frame(
    run_id = paste(mm, tk, rp, aa, sep = "_"), timestamp = ts, model = mm, provider = provider[mm],
    arm = aa, task_id = tk, template_id = sub("_task.*$", "_lib", tk), task_type = ttype[tk],
    tier = tt, rep = rp, run_status = status, reason = "synthetic",
    n_pass = npass, n_total = ntot, score = round(score, 4),
    constraint_ok = runif(1) > 0.05, constraint_reason = "synthetic",
    out_tokens = max(1, tok - 200), prompt_tokens = 200, total_tokens = max(1, tok),
    time_sec = round(runif(1, 1, 40), 2), call_ok = TRUE, stringsAsFactors = FALSE)
}
synth <- do.call(rbind, rows)
write.csv(synth, file.path(sb, "results/results.csv"), row.names = FALSE)
cat(sprintf("Fabricated %d synthetic rows across %d models.\n", nrow(synth), length(models)))

# ---- run the downstream pipeline in the sandbox ----------------------------
run <- function(script) {
  st <- system2("Rscript", c(file.path("R", script), "results/results.csv"),
                stdout = TRUE, stderr = TRUE)
  status <- attr(st, "status")
  list(ok = is.null(status) || status == 0, log = st)
}
old <- setwd(sb); on.exit(setwd(old), add = TRUE)

ok_all <- TRUE
for (s in c("power.R", "analyze.R", "figures.R")) {
  r <- run(s)
  cat(sprintf("  %-12s : %s\n", s, if (r$ok) "OK" else "FAIL"))
  if (!r$ok) { ok_all <- FALSE; cat(paste(r$log, collapse = "\n"), "\n") }
}

# ---- check expected artifacts ----------------------------------------------
expect <- c("results/power.txt", "results/stats_correctness.csv",
            "results/stats_runstatus.csv", "results/stats_tokens.csv",
            "results/stats_constraints.csv", "results/stats_models.txt",
            "results/stats_score_by_model.csv", "results/stats_score_by_tier.csv",
            "results/plots/fig_correctness.png", "results/plots/fig_tokens.png",
            "results/plots/fig_interaction.png", "results/plots/fig_forest.png",
            "results/plots/fig_runstatus.png", "results/plots/fig_tier_effect.png")
for (f in expect) {
  good <- file.exists(f) && file.info(f)$size > 0
  if (!good) ok_all <- FALSE
  cat(sprintf("  %-45s : %s\n", f, if (good) "ok" else "MISSING/EMPTY"))
}

# ---- LaTeX toolchain check: compile a stub including a generated figure -----
stub <- c("\\documentclass{article}", "\\usepackage{graphicx}", "\\begin{document}",
          "Synthetic pipeline check.",
          "\\includegraphics[width=\\linewidth]{results/plots/fig_correctness.png}",
          "\\end{document}")
writeLines(stub, file.path(sb, "stub.tex"))
lt <- system2("pdflatex", c("-interaction=nonstopmode", "-halt-on-error", "stub.tex"),
              stdout = TRUE, stderr = TRUE)
pdf_ok <- file.exists(file.path(sb, "stub.pdf"))
cat(sprintf("  %-45s : %s\n", "pdflatex stub.pdf", if (pdf_ok) "ok" else "FAIL"))
if (!pdf_ok) { ok_all <- FALSE; cat(paste(tail(lt, 15), collapse = "\n"), "\n") }

setwd(old)
unlink(sb, recursive = TRUE)
cat(if (ok_all) "\nSYNTHETIC PIPELINE CHECK: PASS\n" else "\nSYNTHETIC PIPELINE CHECK: FAIL\n")
quit(status = if (ok_all) 0 else 1)
