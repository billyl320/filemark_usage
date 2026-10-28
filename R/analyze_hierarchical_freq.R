#!/usr/bin/env Rscript
# analyze_hierarchical_freq.R: frequentist hierarchical (mixed-effects) robustness check for
# revision R1 (replacing the blme version, R/analyze_hierarchical.R, kept with its outputs in
# results/hierarchical/ as superseded). ADDED after the results were known, as a robustness
# check of the pre-registered task-level analysis. Author decisions: no prior, fully
# frequentist (FileMark round 2, 2026-10-23); token counts modeled as counts (round 3,
# 2026-10-28), because the residuals of the linear model on log tokens still showed spread
# growing with the fitted value and heavy tails.
#
# For each model and contrast, runs (replicates) are nested in tasks, with a random task
# intercept and a random arm effect per task (without the latter the arm effect would be
# tested against run-to-run noise only, the pseudo-replication Referee 1 named; Barr et al.
# 2013). Outcomes and models:
#   token counts (output tokens; total tokens = task prompt + output, main experiment only):
#     reported: negative-binomial GLMM with a log link, lme4::glmer.nb (Hilbe 2011); the arm
#       effect exp(beta) - 1 is the change in the mean count; Wald z test. A Poisson GLMM is
#       fitted first and its Pearson dispersion ratio recorded: it is far above 1, which is
#       why the negative binomial (an extra dispersion parameter theta) is used.
#     backup: quasi-Poisson GLM with task fixed effects and CR2 cluster-robust standard
#       errors by task with Satterthwaite df (clubSandwich; Pustejovsky and Tipton 2018), which
#       assumes only the mean model (Ver Hoef and Boveng 2007). It gives the decision wherever
#       the NB fit fails or is singular, and is reported beside NB everywhere.
#     checks kept from round 2: linear mixed model on log(y + 1) by REML with a Kenward-Roger
#       F test (pbkrtest), and OLS on log(y + 1) with task fixed effects and CR2.
#   correctness (0/1): linear probability model, lmer by REML with Kenward-Roger, and OLS
#     with task fixed effects and CR2 (as in round 2).
# Diagnostics: for NB fits, randomized quantile residuals (Dunn and Smyth 1996): skewness,
# excess kurtosis, Spearman rho of |residual| with the fitted log mean, Shapiro-Wilk p; for
# the log LMM, the same on the conditional residuals plus Shapiro-Wilk p of the random
# effects; for the main experiment's output tokens, a raw-scale LMM (the "before" of the
# before/after transformation figure) and the Box-Cox exponent (MASS::boxcox on the OLS with
# task fixed effects, lambda in [-1, 1]).
# Holm runs within the same families as the task-level analysis, separately per method.
#
#   Rscript R/analyze_hierarchical_freq.R
# Writes results/hierarchical_freq/{estimates,agreement,agreement_by_experiment,
# qq_main_tokens,qq_main_tokens_raw,nb_resid_main,boxcox}.csv and report.txt.

suppressPackageStartupMessages({ library(lme4); library(pbkrtest); library(clubSandwich); library(MASS) })
setwd(normalizePath("."))
OUT <- "results/hierarchical_freq"; dir.create(OUT, showWarnings = FALSE, recursive = TRUE)
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
`%||%` <- function(a, b) if (is.null(a)) b else a
LOCAL <- c("qwen2.5-coder:14b", "qwen3-coder:30b", "llama3.1:latest", "gemma3:27b", "gemma4:26b")
ALL <- c("claude-opus", "claude-sonnet", LOCAL)
set.seed(20261028)   # randomized quantile residuals only

# ---- data: corrected main experiment and local new arms, both scorings -----------------
main <- rd("results/results_main_agentic_r1.csv")
lm_ <- rd("results/rescore_lenient_main_r1.csv")
main$cor_l <- as.integer(lm_$run_status[match(main$run_id, lm_$run_id)] == "correct")
tk <- rd("results/tokens_cost/r1_runs.csv")
main$tot_tokens <- tk$task_prompt_tokens[match(main$run_id, tk$run_id)] + main$out_tokens
newl <- rd("results/results_local_r1.csv")
ll <- rd("results/rescore_lenient_local_r1.csv")
newl$cor_l <- as.integer(ll$run_status[match(newl$run_id, ll$run_id)] == "correct")
newl$tot_tokens <- NA
if (anyNA(main$cor_l) || anyNA(newl$cor_l)) stop("lenient outcome missing")
prep <- function(d) { d$ytok <- round(d$out_tokens); d$ytot <- round(d$tot_tokens); d$cor_s <- as.integer(d$run_status == "correct")
  d$cond <- ifelse(grepl("__editblock_force", d$run_id), paste0(d$arm, "@editblock_force"),
            ifelse(grepl("__full_force", d$run_id), paste0(d$arm, "@full_force"), paste0(d$arm, "@main")))
  d[, c("run_id", "model", "task_id", "tier", "cond", "ytok", "ytot", "cor_s", "cor_l")] }
d <- rbind(prep(main), prep(newl))
COUNT <- c("ytok", "ytot")

skew <- function(r) { r <- r - mean(r); mean(r^3) / mean(r^2)^1.5 }
exkurt <- function(r) { r <- r - mean(r); mean(r^4) / mean(r^2)^2 - 3 }
sw <- function(v) { v <- v[is.finite(v)]; if (length(unique(round(v, 10))) < 3) return(NA); if (length(v) > 5000) v <- sample(v, 5000); shapiro.test(v)$p.value }
diag_of <- function(r, fv) list(skew = skew(r), exkurt = exkurt(r), rho = suppressWarnings(cor(abs(r), fv, method = "spearman")), sw = sw(r))
qresid_nb <- function(y, mu, theta) { lo <- pnbinom(y - 1, size = theta, mu = mu); hi <- pnbinom(y, size = theta, mu = mu)
  qnorm(pmin(pmax(runif(length(y), lo, hi), 1e-12), 1 - 1e-12)) }
ctrl <- glmerControl(optimizer = "bobyqa", optCtrl = list(maxfun = 2e5))

fit_one <- function(x, outcome) {
  x <- x[!is.na(x[[outcome]]), ]; x$trt <- as.integer(x$is_a); x$y <- x[[outcome]]; x$task_id <- factor(x$task_id)
  is_count <- outcome %in% COUNT
  if (!is_count && all(x$y == x$y[1]))
    return(list(note = if (x$y[1] == 1) "no variation (all correct)" else "no variation (none correct)"))
  warn <- character(0)
  keep <- function(w) { warn <<- c(warn, conditionMessage(w)); invokeRestart("muffleWarning") }
  quiet <- function(expr) withCallingHandlers(suppressMessages(expr), warning = keep)
  out <- list()
  # ---- linear mixed model (log scale for counts; linear probability model for correctness)
  x$yl <- if (is_count) log(x$y + 1) else x$y
  f1 <- quiet(lmer(yl ~ trt + (1 + trt | task_id), data = x, REML = TRUE))
  f0 <- quiet(lmer(yl ~ 1 + (1 + trt | task_id), data = x, REML = TRUE))
  b <- unname(fixef(f1)["trt"])
  kr <- tryCatch(quiet(KRmodcomp(f1, f0)), error = function(e) NULL)
  V <- tryCatch(quiet(as.matrix(vcovAdj(f1))), error = function(e) NULL)
  se <- if (is.null(V)) NA else sqrt(V["trt", "trt"])
  ddf <- if (is.null(kr)) NA else kr$stats$ddf; p <- if (is.null(kr)) NA else kr$stats$p.value
  vc <- as.data.frame(VarCorr(f1))
  bnd <- c(if (any(vc$grp == "task_id" & is.na(vc$var2) & vc$vcov < 1e-10, na.rm = TRUE)) "variance at zero",
           if (any(!is.na(vc$var2) & abs(vc$sdcor) > 0.9999, na.rm = TRUE)) "correlation at +-1")
  tr <- function(v) if (is_count) exp(v) - 1 else v
  r <- resid(f1); fv <- fitted(f1); re <- ranef(f1)$task_id; dg <- diag_of(r, fv)
  out <- c(out, list(lmm_est = b, lmm_se = se, lmm_ddf = ddf, lmm_p = p, lmm_effect = tr(b), lmm_lo = tr(b - qt(0.975, ddf) * se),
    lmm_hi = tr(b + qt(0.975, ddf) * se), lmm_singular = isSingular(f1), lmm_boundary = if (length(bnd)) paste(bnd, collapse = "; ") else "",
    lmm_skew = dg$skew, lmm_exkurt = dg$exkurt, lmm_rho = dg$rho, lmm_sw = dg$sw, sw_p_intercepts = sw(re[, 1]), sw_p_slopes = sw(re[, 2]),
    qq = data.frame(resid = r / sigma(f1), fitted = fv)))
  # ---- OLS with task fixed effects, CR2 by task (log scale for counts)
  ols <- lm(yl ~ trt + task_id, data = x)
  cr <- tryCatch(as.data.frame(coef_test(ols, vcov = "CR2", cluster = x$task_id, test = "Satterthwaite", coefs = "trt")), error = function(e) NULL)
  out <- c(out, list(cr2_est = if (is.null(cr)) NA else cr$beta[1], cr2_effect = if (is.null(cr)) NA else tr(cr$beta[1]),
    cr2_se = if (is.null(cr)) NA else cr$SE[1], cr2_df = if (is.null(cr)) NA else cr$df_Satt[1], cr2_p = if (is.null(cr)) NA else cr$p_Satt[1]))
  if (is_count) {
    # ---- Poisson GLMM: dispersion only
    fp <- tryCatch(quiet(glmer(y ~ trt + (1 + trt | task_id), data = x, family = poisson, control = ctrl)), error = function(e) NULL)
    out$pois_dispersion <- if (is.null(fp)) NA else sum(residuals(fp, type = "pearson")^2) / df.residual(fp)
    # ---- negative-binomial GLMM (reported)
    nwarn <- length(warn)
    fn <- tryCatch(quiet(glmer.nb(y ~ trt + (1 + trt | task_id), data = x, control = ctrl)), error = function(e) NULL)
    # lme4 2.0.1's glmer.nb emits an internal "longer object length is not a multiple" warning on
    # every fit; it is not a convergence problem and is not counted (convergence warnings are)
    nb_warn <- any(!grepl("longer object length", warn[seq_len(length(warn))[-seq_len(nwarn)]]))
    if (!is.null(fn)) {
      cf <- summary(fn)$coefficients["trt", ]; bb <- unname(cf["Estimate"]); ss <- unname(cf["Std. Error"])
      mu <- fitted(fn); th <- getME(fn, "glmer.nb.theta"); qr <- qresid_nb(x$y, mu, th); dq <- diag_of(qr, log(mu))
      out <- c(out, list(nb_est = bb, nb_se = ss, nb_p = 2 * pnorm(-abs(bb / ss)), nb_effect = exp(bb) - 1, nb_lo = exp(bb - 1.96 * ss) - 1,
        nb_hi = exp(bb + 1.96 * ss) - 1, nb_theta = th, nb_dispersion = sum(residuals(fn, type = "pearson")^2) / df.residual(fn),
        nb_singular = isSingular(fn), nb_warning = nb_warn, nb_skew = dq$skew, nb_exkurt = dq$exkurt, nb_rho = dq$rho, nb_sw = dq$sw,
        nbres = data.frame(qresid = qr, fitted_log_mean = log(mu))))
    } else out <- c(out, list(nb_est = NA, nb_se = NA, nb_p = NA, nb_effect = NA, nb_lo = NA, nb_hi = NA, nb_theta = NA, nb_dispersion = NA,
                              nb_singular = NA, nb_warning = TRUE, nb_skew = NA, nb_exkurt = NA, nb_rho = NA, nb_sw = NA))
    # ---- quasi-Poisson GLM with task fixed effects, CR2 by task (backup and check)
    qp <- glm(y ~ trt + task_id, data = x, family = quasipoisson)
    cq <- tryCatch(as.data.frame(coef_test(qp, vcov = "CR2", cluster = x$task_id, test = "Satterthwaite", coefs = "trt")), error = function(e) NULL)
    out <- c(out, list(qp_est = if (is.null(cq)) NA else cq$beta[1], qp_effect = if (is.null(cq)) NA else exp(cq$beta[1]) - 1,
      qp_se = if (is.null(cq)) NA else cq$SE[1], qp_df = if (is.null(cq)) NA else cq$df_Satt[1], qp_p = if (is.null(cq)) NA else cq$p_Satt[1],
      qp_dispersion = summary(qp)$dispersion))
    # the reported count decision: NB unless it failed or is singular, then the quasi-Poisson CR2 backup
    use_backup <- is.na(out$nb_p) || isTRUE(out$nb_singular)
    out <- c(out, list(count_method = if (use_backup) "quasi-Poisson CR2 (backup)" else "negative binomial",
      count_effect = if (use_backup) out$qp_effect else out$nb_effect, count_p = if (use_backup) out$qp_p else out$nb_p))
  }
  out$note <- if (length(warn)) paste("warning:", paste(unique(substr(gsub("\n", " ", warn), 1, 60)), collapse = "; ")) else ""
  out
}

spec <- rbind(
  data.frame(family = "main", contrast = "treatment vs control", a = "treatment@main", b = "control@main", tiers = "T1-T6"),
  data.frame(family = "E-A", contrast = c("A1 format at fixed wording", "A2 wording at fixed format"),
             a = c("treatment@main", "fb_list@main"), b = c("fb_list@main", "control@main"), tiers = "T4-T6"),
  data.frame(family = "E-B", contrast = c("off5 vs accurate", "caller vs accurate", "symptom vs accurate"),
             a = c("off5@main", "caller@main", "symptom@main"), b = "treatment@main", tiers = "T4-T6"))
OC <- c(ytok = "output tokens", ytot = "total tokens", cor_s = "correct (strict)", cor_l = "correct (lenient)")
rows <- list(); qq <- list(); nbres <- list()
for (k in seq_len(nrow(spec))) {
  s <- spec[k, ]
  for (m in if (s$family == "main") ALL else LOCAL) {
    x <- d[d$model == m & d$cond %in% c(s$a, s$b), ]
    if (s$tiers == "T4-T6") x <- x[x$tier %in% c("T4", "T5", "T6"), ]
    x$is_a <- x$cond == s$a
    for (o in if (s$family == "main") names(OC) else setdiff(names(OC), "ytot")) {
      r <- fit_one(x, o); g <- function(k) r[[k]] %||% NA
      rows[[length(rows) + 1]] <- data.frame(family = s$family, contrast = s$contrast, model = m, outcome = OC[[o]],
        n_runs = nrow(x), n_tasks = length(unique(x$task_id)),
        count_method = g("count_method"), count_effect = g("count_effect"), count_p = g("count_p"),
        nb_effect = g("nb_effect"), nb_lo = g("nb_lo"), nb_hi = g("nb_hi"), nb_p = g("nb_p"), nb_theta = g("nb_theta"),
        nb_dispersion = g("nb_dispersion"), nb_singular = g("nb_singular"), nb_warning = g("nb_warning"), pois_dispersion = g("pois_dispersion"),
        nb_skew = g("nb_skew"), nb_exkurt = g("nb_exkurt"), nb_rho = g("nb_rho"), nb_sw = g("nb_sw"),
        qp_effect = g("qp_effect"), qp_df = g("qp_df"), qp_p = g("qp_p"), qp_dispersion = g("qp_dispersion"),
        lmm_effect = g("lmm_effect"), lmm_lo = g("lmm_lo"), lmm_hi = g("lmm_hi"), lmm_ddf = g("lmm_ddf"), lmm_p = g("lmm_p"),
        lmm_singular = g("lmm_singular"), lmm_boundary = g("lmm_boundary"), lmm_skew = g("lmm_skew"), lmm_exkurt = g("lmm_exkurt"),
        lmm_rho = g("lmm_rho"), lmm_sw = g("lmm_sw"), sw_p_intercepts = g("sw_p_intercepts"), sw_p_slopes = g("sw_p_slopes"),
        cr2_effect = g("cr2_effect"), cr2_df = g("cr2_df"), cr2_p = g("cr2_p"), note = r$note, stringsAsFactors = FALSE)
      if (s$family == "main" && o == "ytok") { qq[[m]] <- cbind(model = m, r$qq); if (!is.null(r$nbres)) nbres[[m]] <- cbind(model = m, r$nbres) }
    }
  }
}
est <- do.call(rbind, rows)
hp <- function(p) { out <- rep(NA_real_, length(p)); ok <- !is.na(p); out[ok] <- p.adjust(p[ok], "holm"); out }
for (k in c("count_p", "nb_p", "qp_p", "lmm_p", "cr2_p")) est[[paste0(k, "_holm")]] <- ave(est[[k]], est$family, est$outcome, FUN = hp)
# the reported hierarchical decision: the count model for token counts, the LPM (Kenward-Roger) for correctness
est$rep_method <- ifelse(est$outcome %in% c("output tokens", "total tokens"), est$count_method, "linear probability model (KR)")
est$rep_effect <- ifelse(est$outcome %in% c("output tokens", "total tokens"), est$count_effect, est$lmm_effect)
est$rep_p_holm <- ifelse(est$outcome %in% c("output tokens", "total tokens"), est$count_p_holm, est$lmm_p_holm)
# the assumption-free check: quasi-Poisson CR2 for counts, CR2 for correctness
est$rob_effect <- ifelse(est$outcome %in% c("output tokens", "total tokens"), est$qp_effect, est$cr2_effect)
est$rob_p_holm <- ifelse(est$outcome %in% c("output tokens", "total tokens"), est$qp_p_holm, est$cr2_p_holm)

# ---- raw-scale LMM (before) and Box-Cox exponent, main experiment output tokens ----------
raw <- list(); bc <- list()
for (m in ALL) {
  x <- d[d$model == m & d$cond %in% c("treatment@main", "control@main"), ]; x$trt <- as.integer(x$cond == "treatment@main"); x$task_id <- factor(x$task_id)
  f <- suppressWarnings(suppressMessages(lmer(ytok ~ trt + (1 + trt | task_id), data = x, REML = TRUE)))
  raw[[m]] <- data.frame(model = m, resid = resid(f) / sigma(f), fitted = fitted(f))
  b <- boxcox(ytok + 1 ~ trt + task_id, data = x, lambda = seq(-1, 1, 0.05), plotit = FALSE)
  dgr <- diag_of(resid(f), fitted(f)); dgl <- est[est$family == "main" & est$model == m & est$outcome == "output tokens", ]
  bc[[m]] <- data.frame(model = m, lambda = b$x[which.max(b$y)], raw_skew = dgr$skew, raw_exkurt = dgr$exkurt, raw_rho = dgr$rho, raw_sw = dgr$sw,
                        log_skew = dgl$lmm_skew, log_exkurt = dgl$lmm_exkurt, log_rho = dgl$lmm_rho, log_sw = dgl$lmm_sw,
                        nb_skew = dgl$nb_skew, nb_exkurt = dgl$nb_exkurt, nb_rho = dgl$nb_rho, nb_sw = dgl$nb_sw)
}

# ---- agreement with the task-level (primary) decisions --------------------------------
cs <- rd("results/clustered/r1_strict_models.csv"); cl <- rd("results/clustered/r1_lenient_models.csv")
# Task-level reference for the token outcomes of the main experiment: the typical-task estimand,
# exp(mean task-level difference of mean log values) - 1, which is the quantity the count model's
# multiplicative arm effect estimates, with its pre-registered sign-flip p (results/token_estimands/
# main.csv; FileMark round 3, 2026-10-28). The aggregate change (ratio of totals) is a different
# estimand and is not compared with the hierarchical estimates.
tc <- rd("results/token_estimands/main.csv"); tc <- tc[tc$group == "all", ]
na <- rd("results/new_arms/contrasts.csv"); na <- na[na$scope == "confirmatory", ]
tl <- function(fam, con, m, out) {
  if (fam == "main") {
    if (out %in% c("output tokens", "total tokens")) { x <- tc[tc$model == m & tc$quantity == out, ]; p <- x$typ_p_holm; e <- x$typ_change }
    else { x <- if (out == "correct (strict)") cs else cl; x <- x[x$model == m, ]
      p <- x$cor_p_signflip_holm; e <- x$cor_diff }
  } else { x <- na[na$contrast == con & na$model == m, ]
    p <- switch(out, "output tokens" = x$tok_p_holm, "correct (strict)" = x$cor_s_p_holm, "correct (lenient)" = x$cor_l_p_holm)
    e <- switch(out, "output tokens" = x$tok_change, "correct (strict)" = x$cor_s_diff, "correct (lenient)" = x$cor_l_diff) }
  c(p = if (length(p)) p else NA, e = if (length(e)) e else NA) }
dec <- function(p) ifelse(is.na(p), "not testable", ifelse(p < 0.05, "reject", "do not reject"))
sd_ <- function(a, b) if (is.na(a) || is.na(b) || a == 0 || b == 0) NA else sign(a) == sign(b)
ag <- do.call(rbind, lapply(seq_len(nrow(est)), function(i) { r <- est[i, ]; t <- tl(r$family, r$contrast, r$model, r$outcome)
  data.frame(family = r$family, contrast = r$contrast, model = r$model, outcome = r$outcome,
             task_level_effect = t[["e"]], task_level_p_holm = t[["p"]], task_level_decision = dec(t[["p"]]),
             rep_method = r$rep_method, rep_effect = r$rep_effect, rep_p_holm = r$rep_p_holm, rep_decision = dec(r$rep_p_holm),
             rep_agrees = dec(t[["p"]]) == dec(r$rep_p_holm), rep_same_direction = sd_(t[["e"]], r$rep_effect),
             rob_effect = r$rob_effect, rob_p_holm = r$rob_p_holm, rob_decision = dec(r$rob_p_holm),
             rob_agrees = dec(t[["p"]]) == dec(r$rob_p_holm), rob_same_direction = sd_(t[["e"]], r$rob_effect),
             loglmm_effect = r$lmm_effect, loglmm_p_holm = r$lmm_p_holm, loglmm_decision = dec(r$lmm_p_holm),
             loglmm_agrees = dec(t[["p"]]) == dec(r$lmm_p_holm), lmm_failed = !is.na(r$lmm_singular) & is.na(r$lmm_p),
             nb_singular = r$nb_singular, lmm_singular = r$lmm_singular, stringsAsFactors = FALSE) }))
testable <- function(x, col) x[x$task_level_decision != "not testable" | x[[col]] != "not testable", ]
by_exp <- do.call(rbind, lapply(c("main", "E-A", "E-B", "all"), function(f) {
  x <- if (f == "all") ag else ag[ag$family == f, ]
  tr_ <- testable(x, "rep_decision"); tb <- testable(x, "rob_decision")
  tlm <- testable(x[!x$lmm_failed, ], "loglmm_decision"); tok <- tlm[tlm$outcome %in% c("output tokens", "total tokens"), ]
  data.frame(experiment = c(main = "main experiment", "E-A" = "decomposition", "E-B" = "misplaced anchors", all = "all")[[f]],
             rep_testable = nrow(tr_), rep_agree = sum(tr_$rep_agrees), rep_dir_agree = sum(tr_$rep_same_direction %in% TRUE),
             rob_testable = nrow(tb), rob_agree = sum(tb$rob_agrees), rob_dir_agree = sum(tb$rob_same_direction %in% TRUE),
             loglmm_token_testable = nrow(tok), loglmm_token_agree = sum(tok$loglmm_agrees),
             nb_fits = sum(!is.na(x$nb_singular)), nb_singular = sum(x$nb_singular %in% TRUE), nb_backup_used = sum(grepl("backup", x$rep_method)),
             lmm_fits = sum(!is.na(x$lmm_singular)), lmm_singular = sum(x$lmm_singular %in% TRUE), lmm_failed = sum(x$lmm_failed)) }))
write.csv(est, file.path(OUT, "estimates.csv"), row.names = FALSE)
write.csv(ag, file.path(OUT, "agreement.csv"), row.names = FALSE)
write.csv(by_exp, file.path(OUT, "agreement_by_experiment.csv"), row.names = FALSE)
write.csv(do.call(rbind, qq), file.path(OUT, "qq_main_tokens.csv"), row.names = FALSE)
write.csv(do.call(rbind, raw), file.path(OUT, "qq_main_tokens_raw.csv"), row.names = FALSE)
write.csv(do.call(rbind, nbres), file.path(OUT, "nb_resid_main.csv"), row.names = FALSE)
write.csv(do.call(rbind, bc), file.path(OUT, "boxcox.csv"), row.names = FALSE)

cnt <- est[est$outcome %in% c("output tokens", "total tokens"), ]
rep_lines <- c(
  sprintf("Frequentist hierarchical check (%s): %d count fits (NB: %d converged, %d singular, %d with warnings, backup used %d; Poisson dispersion %.1f to %.1f, NB dispersion %.2f to %.2f); %d LMM fits, %d singular",
          format(Sys.time(), "%Y-%m-%d %H:%M"), nrow(cnt), sum(!is.na(cnt$nb_p)), sum(cnt$nb_singular %in% TRUE), sum(cnt$nb_warning %in% TRUE),
          sum(grepl("backup", cnt$count_method)), min(cnt$pois_dispersion, na.rm = TRUE), max(cnt$pois_dispersion, na.rm = TRUE),
          min(cnt$nb_dispersion, na.rm = TRUE), max(cnt$nb_dispersion, na.rm = TRUE), sum(!is.na(est$lmm_singular)), sum(est$lmm_singular %in% TRUE)),
  "Agreement with the task-level decisions (Holm p < 0.05), by experiment:", capture.output(print(by_exp, row.names = FALSE)),
  "Reported-model disagreements:", capture.output(print(testable(ag, "rep_decision")[!testable(ag, "rep_decision")$rep_agrees,
    c("family", "contrast", "model", "outcome", "task_level_p_holm", "rep_method", "rep_p_holm", "rob_p_holm")], row.names = FALSE)),
  "Robust-check disagreements:", capture.output(print(testable(ag, "rob_decision")[!testable(ag, "rob_decision")$rob_agrees,
    c("family", "contrast", "model", "outcome", "task_level_p_holm", "rob_p_holm")], row.names = FALSE)),
  "Main experiment, token models:", capture.output(print(cnt[cnt$family == "main", c("model", "outcome", "pois_dispersion", "nb_theta", "nb_dispersion", "nb_effect", "nb_p_holm", "qp_effect", "qp_p_holm", "lmm_effect", "lmm_p_holm")], row.names = FALSE, digits = 3)),
  "Box-Cox exponent and residual diagnostics (raw LMM, log LMM, NB quantile residuals):", capture.output(print(do.call(rbind, bc), row.names = FALSE, digits = 3)))
writeLines(rep_lines, file.path(OUT, "report.txt")); cat(rep_lines, sep = "\n")
