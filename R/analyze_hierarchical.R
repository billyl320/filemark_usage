#!/usr/bin/env Rscript
# analyze_hierarchical.R: hierarchical (mixed-effects) robustness check for revision R1
# (referee comment R1.1: "a statistical treatment that respects the hierarchical
# structure of tasks, models, and repeated generations"). ADDED after the results were
# known, as a robustness check of the pre-registered task-level analysis; it changes no
# primary result (docs/REVISION_LOG.md, 2026-10-22).
#
# For each model, runs (replicates) are the observations, nested in tasks:
#   output tokens: penalized linear mixed model,   log(out + 1) ~ arm + (1 + arm | task_id)
#   correctness:   penalized logistic mixed model, correct      ~ arm + (1 + arm | task_id)
# Both use the maximum a posteriori estimates of blme (Chung et al. 2013) with its default
# Wishart prior on the random-effect covariance, which keeps variance estimates off the
# boundary (no singular fits). The logistic model adds a normal prior (sd 2.5) on the fixed
# effects (Gelman et al. 2008), which keeps the arm effect finite when an arm is correct in
# every run (separation). The arm effect is tested with a Wald z test, and Holm runs within
# the same families as the task-level analysis. Correctness is also reported as the
# task-averaged difference in the probability of a correct run (points).
#
# Families: main experiment, one per outcome and scoring across the seven models; new arms
# (local models), one per experiment and outcome with all of its named contrasts.
#
#   Rscript R/analyze_hierarchical.R
# Writes results/hierarchical/{estimates,agreement}.csv and report.txt.

suppressPackageStartupMessages({ library(lme4); library(blme) })
setwd(normalizePath("."))
OUT <- "results/hierarchical"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
LOCAL <- c("qwen2.5-coder:14b", "qwen3-coder:30b", "llama3.1:latest", "gemma3:27b", "gemma4:26b")
ALL <- c("claude-opus", "claude-sonnet", LOCAL)

# ---- data: corrected main experiment and local new arms, both scorings --------------
main <- rd("results/results_main_agentic_r1.csv")
lm_ <- rd("results/rescore_lenient_main_r1.csv")
main$cor_l <- as.integer(lm_$run_status[match(main$run_id, lm_$run_id)] == "correct")
newl <- rd("results/results_local_r1.csv")
ll <- rd("results/rescore_lenient_local_r1.csv")
newl$cor_l <- as.integer(ll$run_status[match(newl$run_id, ll$run_id)] == "correct")
if (anyNA(main$cor_l) || anyNA(newl$cor_l)) stop("lenient outcome missing")
prep <- function(d) { d$ltok <- log(d$out_tokens + 1); d$cor_s <- as.integer(d$run_status == "correct")
  d$cond <- ifelse(grepl("__editblock_force", d$run_id), paste0(d$arm, "@editblock_force"),
            ifelse(grepl("__full_force", d$run_id), paste0(d$arm, "@full_force"), paste0(d$arm, "@main")))
  d[, c("run_id", "model", "task_id", "tier", "cond", "ltok", "cor_s", "cor_l")] }
d <- rbind(prep(main), prep(newl))

# ---- one fit: arm effect of condition a against reference b --------------------------
# kind "lmm": penalized linear mixed model (tokens on the log scale; correctness as a
#   linear probability model, whose arm effect is the difference in the probability of a
#   correct run). kind "logit": penalized logistic mixed model, kept as a diagnostic.
fit_one <- function(x, outcome, kind = "lmm") {
  x <- x[!is.na(x[[outcome]]), ]; x$trt <- as.integer(x$is_a); x$y <- x[[outcome]]
  if (outcome != "ltok" && all(x$y == x$y[1]))
    return(list(note = if (x$y[1] == 1) "no variation (all correct)" else "no variation (none correct)"))
  warn <- character(0)
  keep <- function(w) { warn <<- c(warn, conditionMessage(w)); invokeRestart("muffleWarning") }
  f <- withCallingHandlers(tryCatch(if (kind == "lmm") blme::blmer(y ~ trt + (1 + trt | task_id), data = x, REML = FALSE) else
         blme::bglmer(y ~ trt + (1 + trt | task_id), data = x, family = binomial, fixef.prior = normal(sd = c(2.5, 2.5)),
                      control = glmerControl(optimizer = "bobyqa", optCtrl = list(maxfun = 1e5))),
         error = function(e) NULL), warning = keep)
  if (is.null(f)) return(list(note = "fit failed"))
  cf <- summary(f)$coefficients["trt", ]; b <- unname(cf["Estimate"]); se <- unname(cf["Std. Error"])
  eff <- if (outcome == "ltok") exp(b) - 1 else if (kind == "lmm") b else {
    re <- ranef(f)$task_id; fe <- fixef(f); mean(plogis(fe[1] + re[, 1] + fe[2] + re[, 2]) - plogis(fe[1] + re[, 1])) }
  lo <- if (outcome == "ltok") exp(b - 1.96 * se) - 1 else if (kind == "lmm") b - 1.96 * se else NA
  hi <- if (outcome == "ltok") exp(b + 1.96 * se) - 1 else if (kind == "lmm") b + 1.96 * se else NA
  list(est = b, se = se, p = 2 * pnorm(-abs(b / se)), singular = isSingular(f), effect = eff, lo = lo, hi = hi,
       note = if (length(warn)) paste("warning:", paste(unique(substr(gsub("\n", " ", warn), 1, 70)), collapse = "; ")) else "")
}

spec <- rbind(
  data.frame(family = "main", contrast = "treatment vs control", a = "treatment@main", b = "control@main", tiers = "T1-T6"),
  data.frame(family = "E-A", contrast = c("A1 format at fixed wording", "A2 wording at fixed format"),
             a = c("treatment@main", "fb_list@main"), b = c("fb_list@main", "control@main"), tiers = "T4-T6"),
  data.frame(family = "E-B", contrast = c("off5 vs accurate", "caller vs accurate", "symptom vs accurate"),
             a = c("off5@main", "caller@main", "symptom@main"), b = "treatment@main", tiers = "T4-T6"))
rows <- list()
for (k in seq_len(nrow(spec))) {
  s <- spec[k, ]; models <- if (s$family == "main") ALL else LOCAL
  for (m in models) {
    x <- d[d$model == m & d$cond %in% c(s$a, s$b), ]
    if (s$tiers == "T4-T6") x <- x[x$tier %in% c("T4", "T5", "T6"), ]
    x$is_a <- x$cond == s$a
    for (o in c("ltok", "cor_s", "cor_l")) for (kind in if (o == "ltok") "lmm" else c("lmm", "logit")) {
      r <- fit_one(x, o, kind)
      rows[[length(rows) + 1]] <- data.frame(family = s$family, contrast = s$contrast, model = m, kind = kind,
        outcome = c(ltok = "output tokens", cor_s = "correct (strict)", cor_l = "correct (lenient)")[[o]],
        n_runs = nrow(x), n_tasks = length(unique(x$task_id)),
        estimate = r$est %||% NA, se = r$se %||% NA, effect = r$effect %||% NA, ci_lo = r$lo %||% NA, ci_hi = r$hi %||% NA,
        p = r$p %||% NA, singular = r$singular %||% NA, note = r$note, stringsAsFactors = FALSE)
    }
  }
}
`%||%` <- function(a, b) if (is.null(a)) b else a
est <- do.call(rbind, rows)
est$p_holm <- ave(est$p, est$family, est$outcome, est$kind, FUN = function(p) { out <- rep(NA_real_, length(p)); ok <- !is.na(p); out[ok] <- p.adjust(p[ok], "holm"); out })

# ---- agreement with the task-level (primary) decisions --------------------------------
cs <- rd("results/clustered/r1_strict_models.csv"); cl <- rd("results/clustered/r1_lenient_models.csv")
na <- rd("results/new_arms/contrasts.csv"); na <- na[na$scope == "confirmatory", ]
tl <- function(fam, con, m, out) {
  if (fam == "main") { x <- if (out == "correct (strict)") cs else cl; x <- x[x$model == m, ]
    p <- if (out == "output tokens") x$tok_p_signflip_holm else x$cor_p_signflip_holm
    e <- if (out == "output tokens") x$tok_change else x$cor_diff
  } else { x <- na[na$contrast == con & na$model == m, ]
    p <- switch(out, "output tokens" = x$tok_p_holm, "correct (strict)" = x$cor_s_p_holm, "correct (lenient)" = x$cor_l_p_holm)
    e <- switch(out, "output tokens" = x$tok_change, "correct (strict)" = x$cor_s_diff, "correct (lenient)" = x$cor_l_diff) }
  c(p = if (length(p)) p else NA, e = if (length(e)) e else NA) }
rep_est <- est[est$kind == "lmm", ]   # reported fits; logistic fits are diagnostics only
ag <- do.call(rbind, lapply(seq_len(nrow(rep_est)), function(i) { r <- rep_est[i, ]; t <- tl(r$family, r$contrast, r$model, r$outcome)
  td <- if (is.na(t[["p"]])) "not testable" else if (t[["p"]] < 0.05) "reject" else "do not reject"
  hd <- if (is.na(r$p_holm)) "not testable" else if (r$p_holm < 0.05) "reject" else "do not reject"
  same_dir <- if (is.na(t[["e"]]) || is.na(r$effect) || t[["e"]] == 0 || r$effect == 0) NA else sign(t[["e"]]) == sign(r$effect)
  data.frame(family = r$family, contrast = r$contrast, model = r$model, outcome = r$outcome,
             task_level_effect = t[["e"]], task_level_p_holm = t[["p"]], task_level_decision = td,
             hierarchical_effect = r$effect, hierarchical_p_holm = r$p_holm, hierarchical_decision = hd,
             same_direction = same_dir, decisions_agree = td == hd, stringsAsFactors = FALSE) }))
write.csv(est, file.path(OUT, "estimates.csv"), row.names = FALSE)
write.csv(ag, file.path(OUT, "agreement.csv"), row.names = FALSE)

tested <- ag[ag$task_level_decision != "not testable" | ag$hierarchical_decision != "not testable", ]
lg <- est[est$kind == "logit" & !grepl("^no variation", est$note), ]
rep_lines <- c(sprintf("Hierarchical robustness check (%s): %d reported fits (linear mixed models), singular %d, with warnings %d, failed %d",
                       format(Sys.time(), "%Y-%m-%d %H:%M"), nrow(rep_est), sum(rep_est$singular %in% TRUE),
                       sum(grepl("^warning", rep_est$note)), sum(rep_est$note == "fit failed")),
  sprintf("Diagnostic logistic mixed models (correctness): %d estimable fits, %d failed, %d with convergence warnings, %d with SE > 10",
          nrow(lg), sum(lg$note == "fit failed"), sum(grepl("^warning", lg$note)), sum(lg$se > 10, na.rm = TRUE)),
  sprintf("Decisions (Holm p < 0.05) agree in %d of %d testable comparisons; directions agree in %d of %d.",
          sum(tested$decisions_agree), nrow(tested), sum(tested$same_direction %in% TRUE), sum(!is.na(tested$same_direction))),
  "Disagreements:", capture.output(print(tested[!tested$decisions_agree, c("family", "contrast", "model", "outcome",
    "task_level_p_holm", "hierarchical_p_holm")], row.names = FALSE)))
writeLines(rep_lines, file.path(OUT, "report.txt")); cat(rep_lines, sep = "\n")
