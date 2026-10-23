#!/usr/bin/env Rscript
# analyze_hierarchical_freq.R: frequentist hierarchical (mixed-effects) robustness check for
# revision R1, replacing the blme version (R/analyze_hierarchical.R, kept with its outputs in
# results/hierarchical/ as superseded). The blme fit was a hybrid: a posterior mode under a
# prior on the random-effect covariance with Wald p-values attached. Author decision
# (FileMark round 2, 2026-10-23): no prior, fully frequentist. ADDED after the results were
# known, as a robustness check of the pre-registered task-level analysis.
#
# For each model and contrast, runs (replicates) are nested in tasks:
#   y ~ arm + (1 + arm | task_id), fitted by REML with lme4 (no prior, no penalty)
#   y = log(out + 1) for output tokens; y = 0/1 for correctness (linear probability model)
# The random arm slope stays in every fit: without it the arm effect would be tested against
# run-to-run noise only, the pseudo-replication Referee 1 named (Barr et al. 2013). The arm
# effect is tested with a Kenward-Roger F test (pbkrtest). Fits whose covariance estimate
# lies on the boundary (a variance at zero or a correlation at +-1) are flagged as singular.
#
# Cluster-robust check, free of assumptions about the error distribution: OLS with task fixed
# effects, y ~ arm + task, with CR2 standard errors clustered by task and Satterthwaite
# degrees of freedom (clubSandwich; Pustejovsky and Tipton 2018). It covers the singular fits
# and the linear probability model's two-valued, unequal-variance residuals.
#
# Assumption diagnostics per LMM fit: skewness and excess kurtosis of the conditional
# residuals, Spearman correlation of |residual| with the fitted value, Shapiro-Wilk p of the
# task intercepts and arm slopes (random effects).
#
# Holm runs within the same families as the task-level analysis, separately per method.
#
#   Rscript R/analyze_hierarchical_freq.R
# Writes results/hierarchical_freq/{estimates,agreement,agreement_by_experiment,
# qq_main_tokens}.csv and report.txt.

suppressPackageStartupMessages({ library(lme4); library(pbkrtest); library(clubSandwich) })
setwd(normalizePath("."))
OUT <- "results/hierarchical_freq"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
`%||%` <- function(a, b) if (is.null(a)) b else a
LOCAL <- c("qwen2.5-coder:14b", "qwen3-coder:30b", "llama3.1:latest", "gemma3:27b", "gemma4:26b")
ALL <- c("claude-opus", "claude-sonnet", LOCAL)

# ---- data: corrected main experiment and local new arms, both scorings (as R/analyze_hierarchical.R)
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

skew <- function(r) { r <- r - mean(r); mean(r^3) / mean(r^2)^1.5 }
exkurt <- function(r) { r <- r - mean(r); mean(r^4) / mean(r^2)^2 - 3 }
sw <- function(v) if (length(unique(round(v, 10))) < 3) NA else shapiro.test(v)$p.value

fit_one <- function(x, outcome) {
  x <- x[!is.na(x[[outcome]]), ]; x$trt <- as.integer(x$is_a); x$y <- x[[outcome]]; x$task_id <- factor(x$task_id)
  if (outcome != "ltok" && all(x$y == x$y[1]))
    return(list(note = if (x$y[1] == 1) "no variation (all correct)" else "no variation (none correct)"))
  warn <- character(0)
  keep <- function(w) { warn <<- c(warn, conditionMessage(w)); invokeRestart("muffleWarning") }
  quiet <- function(expr) withCallingHandlers(suppressMessages(expr), warning = keep)
  f1 <- quiet(lmer(y ~ trt + (1 + trt | task_id), data = x, REML = TRUE))
  f0 <- quiet(lmer(y ~ 1 + (1 + trt | task_id), data = x, REML = TRUE))
  b <- unname(fixef(f1)["trt"])
  kr <- tryCatch(quiet(KRmodcomp(f1, f0)), error = function(e) NULL)
  V <- tryCatch(quiet(as.matrix(vcovAdj(f1))), error = function(e) NULL)
  se <- if (is.null(V)) NA else sqrt(V["trt", "trt"])
  ddf <- if (is.null(kr)) NA else kr$stats$ddf; p <- if (is.null(kr)) NA else kr$stats$p.value
  lo <- b - qt(0.975, ddf) * se; hi <- b + qt(0.975, ddf) * se
  vc <- as.data.frame(VarCorr(f1))
  bnd <- c(if (any(vc$grp == "task_id" & is.na(vc$var2) & vc$vcov < 1e-10, na.rm = TRUE)) "variance at zero",
           if (any(!is.na(vc$var2) & abs(vc$sdcor) > 0.9999, na.rm = TRUE)) "correlation at +-1")
  # cluster-robust check: OLS with task fixed effects, CR2 by task, Satterthwaite df
  ols <- lm(y ~ trt + task_id, data = x)
  cr <- tryCatch(as.data.frame(coef_test(ols, vcov = "CR2", cluster = x$task_id, test = "Satterthwaite", coefs = "trt")),
                 error = function(e) NULL)
  b_cr <- if (is.null(cr)) NA else cr$beta[1]; se_cr <- if (is.null(cr)) NA else cr$SE[1]
  df_cr <- if (is.null(cr)) NA else cr$df_Satt[1]; p_cr <- if (is.null(cr)) NA else cr$p_Satt[1]
  # diagnostics
  r <- resid(f1); fv <- fitted(f1); re <- ranef(f1)$task_id
  tr <- function(v) if (outcome == "ltok") exp(v) - 1 else v
  list(est = b, se = se, ddf = ddf, p = p, effect = tr(b), lo = tr(lo), hi = tr(hi),
       singular = isSingular(f1), boundary = if (length(bnd)) paste(bnd, collapse = "; ") else "",
       est_cr = b_cr, effect_cr = tr(b_cr), se_cr = se_cr, df_cr = df_cr, p_cr = p_cr,
       skew = skew(r), exkurt = exkurt(r), hetero_rho = suppressWarnings(cor(abs(r), fv, method = "spearman")),
       sw_int = sw(re[, 1]), sw_slope = sw(re[, 2]),
       qq = if (outcome == "ltok") data.frame(resid = r / sigma(f1), fitted = fv) else NULL,
       note = if (length(warn)) paste("warning:", paste(unique(substr(gsub("\n", " ", warn), 1, 60)), collapse = "; ")) else "")
}

spec <- rbind(
  data.frame(family = "main", contrast = "treatment vs control", a = "treatment@main", b = "control@main", tiers = "T1-T6"),
  data.frame(family = "E-A", contrast = c("A1 format at fixed wording", "A2 wording at fixed format"),
             a = c("treatment@main", "fb_list@main"), b = c("fb_list@main", "control@main"), tiers = "T4-T6"),
  data.frame(family = "E-B", contrast = c("off5 vs accurate", "caller vs accurate", "symptom vs accurate"),
             a = c("off5@main", "caller@main", "symptom@main"), b = "treatment@main", tiers = "T4-T6"))
rows <- list(); qq <- list()
for (k in seq_len(nrow(spec))) {
  s <- spec[k, ]
  for (m in if (s$family == "main") ALL else LOCAL) {
    x <- d[d$model == m & d$cond %in% c(s$a, s$b), ]
    if (s$tiers == "T4-T6") x <- x[x$tier %in% c("T4", "T5", "T6"), ]
    x$is_a <- x$cond == s$a
    for (o in c("ltok", "cor_s", "cor_l")) {
      r <- fit_one(x, o)
      oc <- c(ltok = "output tokens", cor_s = "correct (strict)", cor_l = "correct (lenient)")[[o]]
      g <- function(k) r[[k]] %||% NA
      rows[[length(rows) + 1]] <- data.frame(family = s$family, contrast = s$contrast, model = m, outcome = oc,
        n_runs = nrow(x), n_tasks = length(unique(x$task_id)), estimate = g("est"), se_kr = g("se"), ddf_kr = g("ddf"),
        effect = g("effect"), ci_lo = g("lo"), ci_hi = g("hi"), p_kr = g("p"), singular = g("singular"), boundary = g("boundary"),
        estimate_cr2 = g("est_cr"), effect_cr2 = g("effect_cr"), se_cr2 = g("se_cr"), df_cr2 = g("df_cr"), p_cr2 = g("p_cr"),
        resid_skew = g("skew"), resid_exkurt = g("exkurt"), hetero_rho = g("hetero_rho"), sw_p_intercepts = g("sw_int"),
        sw_p_slopes = g("sw_slope"), note = r$note, stringsAsFactors = FALSE)
      if (s$family == "main" && o == "ltok" && !is.null(r$qq)) qq[[m]] <- cbind(model = m, r$qq)
    }
  }
}
est <- do.call(rbind, rows)
hp <- function(p) { out <- rep(NA_real_, length(p)); ok <- !is.na(p); out[ok] <- p.adjust(p[ok], "holm"); out }
est$p_kr_holm <- ave(est$p_kr, est$family, est$outcome, FUN = hp)
est$p_cr2_holm <- ave(est$p_cr2, est$family, est$outcome, FUN = hp)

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
dec <- function(p) ifelse(is.na(p), "not testable", ifelse(p < 0.05, "reject", "do not reject"))
ag <- do.call(rbind, lapply(seq_len(nrow(est)), function(i) { r <- est[i, ]; t <- tl(r$family, r$contrast, r$model, r$outcome)
  sd_ <- function(a, b) if (is.na(a) || is.na(b) || a == 0 || b == 0) NA else sign(a) == sign(b)
  data.frame(family = r$family, contrast = r$contrast, model = r$model, outcome = r$outcome,
             task_level_effect = t[["e"]], task_level_p_holm = t[["p"]], task_level_decision = dec(t[["p"]]),
             kr_effect = r$effect, kr_p_holm = r$p_kr_holm, kr_decision = dec(r$p_kr_holm), singular = r$singular,
             cr2_effect = r$effect_cr2, cr2_p_holm = r$p_cr2_holm, cr2_decision = dec(r$p_cr2_holm),
             kr_same_direction = sd_(t[["e"]], r$effect), cr2_same_direction = sd_(t[["e"]], r$effect_cr2),
             kr_failed = !is.na(r$singular) && is.na(r$p_kr),
             kr_agrees = dec(t[["p"]]) == dec(r$p_kr_holm), cr2_agrees = dec(t[["p"]]) == dec(r$p_cr2_holm),
             stringsAsFactors = FALSE) }))
by_exp <- do.call(rbind, lapply(c("main", "E-A", "E-B", "all"), function(f) {
  x <- if (f == "all") ag else ag[ag$family == f, ]
  tk <- x[(x$task_level_decision != "not testable" | x$kr_decision != "not testable") & !x$kr_failed, ]   # a failed KR test is not a comparison
  tc <- x[x$task_level_decision != "not testable" | x$cr2_decision != "not testable", ]
  data.frame(experiment = c(main = "main experiment", "E-A" = "decomposition", "E-B" = "misplaced anchors", all = "all")[[f]],
             testable = nrow(tk), kr_decisions_agree = sum(tk$kr_agrees), kr_directions_agree = sum(tk$kr_same_direction %in% TRUE),
             kr_directions_comparable = sum(!is.na(tk$kr_same_direction)), cr2_testable = nrow(tc),
             cr2_decisions_agree = sum(tc$cr2_agrees), cr2_directions_agree = sum(tc$cr2_same_direction %in% TRUE),
             kr_tests_failed = sum(x$kr_failed), singular_fits = sum(x$singular %in% TRUE), fits = sum(!is.na(x$singular))) }))
write.csv(est, file.path(OUT, "estimates.csv"), row.names = FALSE)
write.csv(ag, file.path(OUT, "agreement.csv"), row.names = FALSE)
write.csv(by_exp, file.path(OUT, "agreement_by_experiment.csv"), row.names = FALSE)
write.csv(do.call(rbind, qq), file.path(OUT, "qq_main_tokens.csv"), row.names = FALSE)

fitted_rows <- est[!is.na(est$singular), ]
tk <- ag[(ag$task_level_decision != "not testable" | ag$kr_decision != "not testable") & !ag$kr_failed, ]
rep_lines <- c(
  sprintf("Frequentist hierarchical check (%s): %d LMM fits, singular %d (%s), with warnings %d, KR test failed %d",
          format(Sys.time(), "%Y-%m-%d %H:%M"), nrow(fitted_rows), sum(fitted_rows$singular),
          paste(names(table(fitted_rows$boundary[fitted_rows$singular])), table(fitted_rows$boundary[fitted_rows$singular]), collapse = ", "),
          sum(grepl("^warning", fitted_rows$note)), sum(is.na(fitted_rows$p_kr))),
  "Agreement with the task-level decisions (Holm p < 0.05), by experiment:", capture.output(print(by_exp, row.names = FALSE)),
  "KR disagreements:", capture.output(print(tk[!tk$kr_agrees, c("family", "contrast", "model", "outcome", "task_level_p_holm", "kr_p_holm", "singular")], row.names = FALSE)),
  "CR2 disagreements:", capture.output(print(ag[!ag$cr2_agrees, c("family", "contrast", "model", "outcome", "task_level_p_holm", "cr2_p_holm")], row.names = FALSE)),
  "Residual diagnostics, log-token fits (skewness, excess kurtosis, |resid|~fitted rho):",
  capture.output(print(est[est$outcome == "output tokens", c("family", "contrast", "model", "resid_skew", "resid_exkurt", "hetero_rho", "sw_p_intercepts", "sw_p_slopes")], row.names = FALSE, digits = 3)))
writeLines(rep_lines, file.path(OUT, "report.txt")); cat(rep_lines, sep = "\n")
