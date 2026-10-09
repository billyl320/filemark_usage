#!/usr/bin/env Rscript
# power_clustered.R: the power analysis revisited (referee comment R1.1; revision R1).
# (A) reproduces the original pilot-based calculation exactly as it was done and lists
# its limits; (B) design effects from the replicate clustering; (C) sensitivity: the
# minimum detectable effect (MDE) at the task level, which is the unit of inference.
# No post hoc "observed power" is computed (Hoenig and Heisey 2001).
#
#   Rscript R/power_clustered.R --csv results/results_main_agentic.csv --tag original_strict

args <- commandArgs(trailingOnly = TRUE)
get_opt <- function(flag, default = NULL) { i <- which(args == flag)
  if (length(i) && i < length(args)) args[i + 1L] else default }
in_csv <- get_opt("--csv", "results/results_main_agentic.csv")
len_csv <- get_opt("--lenient")
tag <- get_opt("--tag", "original_strict")
setwd(normalizePath("."))
OUT <- "results/power"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
rep_lines <- character(0); say <- function(...) { s <- sprintf(...); rep_lines <<- c(rep_lines, s); cat(s, "\n") }

say("Power analysis revisited (%s, %s)", tag, in_csv)
say("")
say("(A) The original calculation (R/power.R, results/power.txt, 2026-06-25), reproduced:")
a1 <- power.t.test(delta = 0.119, sd = 0.309, sig.level = 0.05, power = 0.80, type = "one.sample")$n
a2 <- power.prop.test(p1 = 0.595, p2 = 0.786, sig.level = 0.05, power = 0.80)$n
say("  score: power.t.test(delta = 0.119, sd = 0.309, one-sample) -> n = %.1f pairs (reported 55)", a1)
say("  correctness: power.prop.test(p1 = 0.595, p2 = 0.786) -> n = %.1f per arm (reported 92)", a2)
say("  Limits: the pilot had 42 pairs (one task per tier, one replicate, seven models), and its")
say("  local large-tier prompts were truncated like the full runs; the correctness formula is the")
say("  unpaired two-sample one; both treat pairs as independent; the script recommended 2")
say("  replicates (1,008 runs), and the 13 replicates actually run were an explicit choice that")
say("  no script derives.")

d <- read.csv(in_csv, stringsAsFactors = FALSE)
if (!is.null(len_csv)) { l <- read.csv(len_csv, stringsAsFactors = FALSE); i <- match(d$run_id, l$run_id)
  d$run_status <- l$run_status[i]; d$score <- as.numeric(l$score[i]) }
d$correct <- as.integer(d$run_status == "correct"); d$ltok <- log(d$out_tokens + 1)
d$tgroup <- ifelse(d$tier %in% c("T1", "T2", "T3"), "T1-T3", "T4-T6")
key <- c("model", "task_id", "tier", "tgroup", "rep")
pr <- merge(d[d$arm == "control", c(key, "ltok", "correct", "score")], d[d$arm == "treatment", c(key, "ltok", "correct", "score")],
            by = key, suffixes = c(".c", ".t"))
pr$d_tok <- pr$ltok.t - pr$ltok.c; pr$d_cor <- pr$correct.t - pr$correct.c; pr$d_score <- pr$score.t - pr$score.c

icc1 <- function(y, g) { ok <- !is.na(y); y <- y[ok]; g <- factor(g[ok]); if (var(y) == 0) return(NA_real_)
  k <- mean(table(g)); a <- anova(lm(y ~ g)); max((a[1, 3] - a[2, 3]) / (a[1, 3] + (k - 1) * a[2, 3]), 0) }
mde <- function(sd, n) (qt(0.975, n - 1) + qt(0.80, n - 1)) * sd / sqrt(n)

rows <- list()
for (m in unique(pr$model)) for (g in c("all", "T1-T3", "T4-T6")) {
  x <- if (g == "all") pr[pr$model == m, ] else pr[pr$model == m & pr$tgroup == g, ]
  tk <- aggregate(cbind(d_tok, d_cor, d_score) ~ task_id, data = x, FUN = mean, na.action = na.omit)
  n <- nrow(tk); k <- mean(table(x$task_id))
  for (v in c("d_tok", "d_cor", "d_score")) {
    rho <- icc1(x[[v]], x$task_id); s <- sd(tk[[v]]); e <- mde(s, n)
    rows[[length(rows) + 1]] <- data.frame(model = m, tasks = g, n_tasks = n, reps = k,
      outcome = c(d_tok = "output tokens (log ratio)", d_cor = "correctness", d_score = "score")[[v]],
      icc = rho, deff = 1 + (k - 1) * rho, pairs = nrow(x), eff_pairs = nrow(x) / (1 + (k - 1) * rho),
      sd_task_diff = s, mde = e, mde_natural = if (v == "d_tok") sprintf("%.1f%% tokens", 100 * (exp(e) - 1))
        else sprintf("%.1f points", 100 * e), stringsAsFactors = FALSE)
  }
}
tab <- do.call(rbind, rows)
write.csv(tab, file.path(OUT, paste0(tag, "_power.csv")), row.names = FALSE)
say("")
say("(B, C) Replicate clustering and the task-level minimum detectable effect")
say("  (alpha 0.05 two-sided, power 0.80; MDE = (t_.975 + t_.80) x SD(task-level difference) / sqrt(n tasks)):")
for (i in which(tab$tasks == "all")) with(tab[i, ], say("  %-18s %-26s ICC %.2f, design effect %4.1f, effective pairs %5.0f of %d; MDE %s",
  model, outcome, ifelse(is.na(icc), 0, icc), ifelse(is.na(deff), 1, deff), ifelse(is.na(eff_pairs), pairs, eff_pairs), pairs, mde_natural))
say("")
say("  Reading: with 13 replicates the design effect is up to about 10, so 468 pairs per model")
say("  carry the information of as few as about 45 independent ones; power for statements about")
say("  tasks in general is set by the 36 tasks, and more tasks, not more replicates, would raise it.")
writeLines(rep_lines, file.path(OUT, paste0(tag, "_power.txt")))
