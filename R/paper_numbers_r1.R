#!/usr/bin/env Rscript
# paper_numbers_r1.R: the claim ledger for revision R1 of the TOSEM paper. Every number
# the revised manuscript cites comes from a labelled block of results/paper_numbers_r1.txt,
# generated here from committed outputs only (no model calls, no new analysis). A
# quantitative sentence in tosem_main_r1.tex carries "% block Bn" naming its block.
#
#   Rscript R/paper_numbers_r1.R

setwd(normalizePath("."))
rd <- function(f) read.csv(f, stringsAsFactors = FALSE)
out <- character(0)
blk <- function(id, title, src, df) {
  df[] <- lapply(df, function(v) if (is.numeric(v)) signif(v, 5) else v)
  out <<- c(out, sprintf("### [%s] %s", id, title), sprintf("# source: %s", src),
            capture.output(print(df, row.names = FALSE)), "")
}
pct <- function(x) round(100 * x, 1)
mc <- function(f) { x <- rd(f); x }

# ---- main experiment, corrected data ------------------------------------------------
s <- mc("results/clustered/r1_strict_models.csv"); l <- mc("results/clustered/r1_lenient_models.csv")
blk("B1", "Main experiment: output tokens per model, task level (36 tasks), identical under both scorings",
    "results/clustered/r1_lenient_models.csv",
    data.frame(model = l$model, tok_change_pct = pct(l$tok_change), ci_lo = pct(l$tok_ci_lo), ci_hi = pct(l$tok_ci_hi),
               tasks_fewer = l$tok_tasks_fewer, tasks_more = l$tok_tasks_more, p = l$tok_p_signflip, p_holm = l$tok_p_signflip_holm))
blk("B2", "Main experiment: correctness per model, strict scoring", "results/clustered/r1_strict_models.csv",
    data.frame(model = s$model, control = s$cor_ctrl, treatment = s$cor_treat, diff_pts = pct(s$cor_diff),
               ci_lo = pct(s$cor_ci_lo), ci_hi = pct(s$cor_ci_hi),
               up = s$cor_tasks_up, down = s$cor_tasks_down, p = s$cor_p_signflip, p_holm = s$cor_p_signflip_holm))
blk("B3", "Main experiment: correctness per model, lenient scoring", "results/clustered/r1_lenient_models.csv",
    data.frame(model = l$model, control = l$cor_ctrl, treatment = l$cor_treat, diff_pts = pct(l$cor_diff),
               ci_lo = pct(l$cor_ci_lo), ci_hi = pct(l$cor_ci_hi), up = l$cor_tasks_up, down = l$cor_tasks_down,
               p = l$cor_p_signflip, p_holm = l$cor_p_signflip_holm))
ps <- mc("results/clustered/r1_strict_pooled.csv"); pl <- mc("results/clustered/r1_lenient_pooled.csv")
blk("B4", "Main experiment: pooled correctness over models (task level)", "results/clustered/r1_{strict,lenient}_pooled.csv",
    transform(rbind(cbind(scoring = "strict", ps), cbind(scoring = "lenient", pl)), cor_diff = pct(cor_diff), score_diff = pct(score_diff)))
blk("B5", "Main experiment: per-tier token change and correctness difference (descriptive, lenient)",
    "results/clustered/r1_lenient_tiers.csv", transform(mc("results/clustered/r1_lenient_tiers.csv"),
      tok_change = pct(tok_change), cor_diff = pct(cor_diff)))
blk("B6", "Main experiment: arm x tier, split-plot ANOVA on task means", "results/clustered/r1_{strict,lenient}_interaction.csv",
    rbind(cbind(scoring = "strict", mc("results/clustered/r1_strict_interaction.csv")),
          cbind(scoring = "lenient", mc("results/clustered/r1_lenient_interaction.csv"))))
blk("B7", "Clustering: ICC and design effects (13 replicates)", "results/clustered/r1_lenient_icc.csv",
    mc("results/clustered/r1_lenient_icc.csv"))

# ---- tokens and cost (R2.1) ---------------------------------------------------
tc <- mc("results/tokens_cost/r1_contrasts.csv")
blk("B8", "Token classes and cost: task-level % change, treatment vs control", "results/tokens_cost/r1_contrasts.csv",
    data.frame(model = tc$model, tgroup = tc$tgroup, task_prompt = pct(tc$task_prompt_tokens_change),
               input_as_run = pct(tc$input_as_run_change), total_as_run = pct(tc$total_tokens_as_run_change),
               total_api = pct(tc$total_tokens_api_change), cost_cli = pct(tc$cost_cli_change), p_cost_cli = tc$cost_cli_p_signflip,
               cost_api = pct(tc$cost_api_change), p_cost_api = tc$cost_api_p_signflip))
ts <- mc("results/tokens_cost/r1_summary.csv")
blk("B9", "Per-call means by model, arm, tier group (hosted cost in USD at backed-out prices)", "results/tokens_cost/r1_summary.csv",
    ts[, c("model", "arm", "tgroup", "task_prompt_tokens", "out_tokens", "total_tokens_as_run", "cost_cli", "cost_api",
           "correct_lenient", "cost_cli_per_correct_lenient", "cost_api_per_correct_lenient", "time_sec")])

# ---- new arms -----------------------------------------------------------------
na <- mc("results/new_arms/contrasts.csv")
sel <- function(x) data.frame(contrast = x$contrast, model = x$model, tok_pct = pct(x$tok_change), tok_lo = pct(x$tok_ci_lo),
  tok_hi = pct(x$tok_ci_hi), tok_p = x$tok_p, tok_pH = x$tok_p_holm, cor_s_b = x$cor_s_b, cor_s_a = x$cor_s_a,
  cor_s_pts = pct(x$cor_s_diff), cor_s_lo = pct(x$cor_s_ci_lo), cor_s_hi = pct(x$cor_s_ci_hi), cor_s_pH = x$cor_s_p_holm,
  cor_l_pts = pct(x$cor_l_diff), cor_l_lo = pct(x$cor_l_ci_lo), cor_l_hi = pct(x$cor_l_ci_hi), cor_l_p = x$cor_l_p, cor_l_pH = x$cor_l_p_holm)
blk("B10", "E-A decomposition, confirmatory (local; Holm across the experiment)", "results/new_arms/contrasts.csv",
    sel(na[na$scope == "confirmatory" & na$experiment == "E-A", ]))
blk("B11", "E-B misplaced anchors, confirmatory (local; Holm across the experiment)", "results/new_arms/contrasts.csv",
    sel(na[na$scope == "confirmatory" & na$experiment == "E-B", ]))
ec <- mc("results/new_arms/ec_anova.csv")
blk("B12", "E-C arm x tier under the edit-block contract (one-way ANOVA across T1-T6)", "results/new_arms/ec_anova.csv",
    ec[, c("model", "scope", "tok_F", "tok_p", "tok_p_holm", "tok_kw", "cor_s_F", "cor_s_p", "cor_s_p_holm", "cor_l_p", "cor_l_p_holm")])
ds <- mc("results/new_arms/descriptive.csv")
blk("B13", "Descriptive contrasts (components, ci_export, misplaced vs fb_list, T4 contract)", "results/new_arms/descriptive.csv",
    data.frame(contrast = ds$contrast, model = ds$model, tok_pct = pct(ds$tok_change), tok_p = ds$tok_p,
               cor_l_b = ds$cor_l_b, cor_l_a = ds$cor_l_a, cor_l_pts = pct(ds$cor_l_diff), cor_l_p = ds$cor_l_p))
blk("B14", "2 x 2 wording x format interaction (descriptive)", "results/new_arms/interaction_2x2.csv", mc("results/new_arms/interaction_2x2.csv"))
blk("B15", "Claude, new arms (EXPLORATORY, nominal p; July references)", "results/new_arms/contrasts.csv",
    sel(na[na$scope == "exploratory", ]))
blk("B16", "Claude, new arms without the 26 tool-use runs (sensitivity)", "results/new_arms/contrasts.csv",
    sel(na[na$scope == "exploratory, tool-use runs excluded", ]))

# ---- collateral damage, failures, drift, Sonnet cases, power -------------------
col <- function(tag) { x <- mc(sprintf("results/collateral/%s_runs.csv", tag)); x <- x[x$checked, ]
  data.frame(set = tag, runs = nrow(x), damaged = sum(x$unflawed_changed > 0), damaged_treatment = sum(x$unflawed_changed > 0 & x$arm == "treatment"),
             damaged_and_correct = sum(x$unflawed_changed > 0 & x$run_status == "correct")) }
blk("B17", "Collateral damage (unflawed blocks whose result changed)", "results/collateral/*_runs.csv",
    do.call(rbind, lapply(c("r1_strict", "r1_lenient", "r1_patch_strict", "r1_patch_lenient", "r1_newarms_local", "r1_newarms_claude",
                            "original_strict"), col)))
cn <- rbind(mc("results/collateral/r1_newarms_local_runs.csv"), mc("results/collateral/r1_newarms_claude_runs.csv"))
cn$arm2 <- sub("^.*__rep[0-9]+__([a-z0-9_]+)__.*$", "\\1", cn$run_id); cn <- cn[cn$checked, ]
blk("B18", "Collateral damage in the new arms by model and arm (only arms with damage)", "results/collateral/r1_newarms_*_runs.csv",
    { a <- aggregate(cbind(runs = 1, damaged = unflawed_changed > 0) ~ model + arm2, cn, sum); a[a$damaged > 0, ] })
ft <- mc("results/failure_taxonomy/r1_main_summary.csv")
blk("B19", "Failure taxonomy, main experiment, corrected data (runs per category)", "results/failure_taxonomy/r1_main_summary.csv",
    ft[ft$runs > 0, ])
blk("B20", "Hosted drift check (pre-registered rule), changes in percent", "results/drift_check.csv",
    transform(mc("results/drift_check.csv"), median_change = pct(median_change), range_lo = pct(range_lo), range_hi = pct(range_hi), half_mde = pct(half_mde)))
tu <- mc("results/tool_use_r1.csv")
blk("B28", "Hosted tool use: July main wave and revision new arms (runs with more than one turn)", "results/run_accounting.md, results/tool_use_r1.csv",
    data.frame(set = c("July (main experiment and function-patch wave)", "revision new arms and drift check"), runs = c(2808, 1116),
               tool_use_runs = c(11, nrow(tu)), pct = c(pct(11 / 2808), pct(nrow(tu) / 1116))))
cs <- mc("results/case_sonnet.csv")
blk("B21", "Claude Sonnet discordant pairs (main experiment)", "results/case_sonnet.csv",
    as.data.frame(table(mechanism = cs$mechanism, failing_arm = cs$failing_arm)))
pw <- mc("results/power/r1_lenient_power.csv")
blk("B22", "Task-level minimum detectable effects, main experiment", "results/power/r1_lenient_power.csv",
    pw[, c("model", "tasks", "n_tasks", "outcome", "icc", "deff", "mde_natural")])
blk("B23", "New-arm minimum detectable effects (Section 7 and addendum)", "results/power/new_arm_mde.csv", mc("results/power/new_arm_mde.csv"))

# ---- truncation: original vs corrected, function-patch wave ----------------------
o <- mc("results/clustered/original_lenient_models.csv")
m <- merge(o[, c("model", "tok_change", "cor_ctrl", "cor_treat", "cor_diff", "cor_p_signflip_holm")],
           l[, c("model", "tok_change", "cor_ctrl", "cor_treat", "cor_diff", "cor_p_signflip_holm")], by = "model", suffixes = c(".orig", ".r1"))
blk("B24", "Original (truncated) vs corrected local results, lenient (Appendix on truncation)", "results/clustered/{original,r1}_lenient_models.csv",
    transform(m, tok_change.orig = pct(tok_change.orig), tok_change.r1 = pct(tok_change.r1), cor_diff.orig = pct(cor_diff.orig), cor_diff.r1 = pct(cor_diff.r1)))
pp <- mc("results/clustered/r1_patch_lenient_models.csv")
blk("B25", "Function-patch wave (T4-T6, 18 tasks), corrected data, lenient", "results/clustered/r1_patch_lenient_models.csv",
    data.frame(model = pp$model, tok_pct = pct(pp$tok_change), tok_lo = pct(pp$tok_ci_lo), tok_hi = pct(pp$tok_ci_hi),
               tok_pH = pp$tok_p_signflip_holm, control = pp$cor_ctrl, treatment = pp$cor_treat, cor_pts = pct(pp$cor_diff),
               cor_lo = pct(pp$cor_ci_lo), cor_hi = pct(pp$cor_ci_hi), up = pp$cor_tasks_up, down = pp$cor_tasks_down,
               cor_pH = pp$cor_p_signflip_holm))

gr <- mc("results/clustered/r1_lenient_groups.csv")
blk("B26", "Main experiment: output tokens and correctness by tier group (T1-T3, T4-T6), task level", "results/clustered/r1_lenient_groups.csv",
    data.frame(model = gr$model, group = gr$set, n_tasks = gr$n_tasks, tok_pct = pct(gr$tok_change), tok_lo = pct(gr$tok_ci_lo), tok_hi = pct(gr$tok_ci_hi),
               tok_p = gr$tok_p_signflip, cor_ctrl = gr$cor_ctrl, cor_treat = gr$cor_treat, cor_pts = pct(gr$cor_diff), cor_p = gr$cor_p_signflip))
blk("B27", "Hosted latency per call (s) and cost per call (USD), by arm and tier group", "results/tokens_cost/r1_summary.csv",
    ts[grepl("claude", ts$model), c("model", "arm", "tgroup", "out_tokens", "time_sec", "cost_cli", "cost_api")])

# ---- author's review rounds 1 to 3 (2026-10-22, 2026-10-23, 2026-10-28) ------------------
# Hierarchical check: results/hierarchical_freq/ (R/analyze_hierarchical_freq.R): negative-
# binomial GLMM for token counts (quasi-Poisson CR2 backup; log LMM and log CR2 as checks),
# linear probability model with Kenward-Roger for correctness (CR2 check). The blme version in
# results/hierarchical/ is superseded. Token estimands: results/token_estimands/.
he <- mc("results/hierarchical_freq/estimates.csv")
blk("B29", "Hierarchical robustness check (added, not pre-registered): reported model (negative binomial for token counts, with the quasi-Poisson CR2 backup where NB failed or was singular; linear probability model with Kenward-Roger for correctness), the robust check (quasi-Poisson CR2 for counts, CR2 for correctness), and the log LMM; effects in % (tokens) or points",
    "results/hierarchical_freq/estimates.csv",
    data.frame(family = he$family, contrast = he$contrast, model = he$model, outcome = he$outcome, rep_method = substr(he$rep_method, 1, 26),
               rep_effect = pct(he$rep_effect), rep_pH = he$rep_p_holm, nb_lo = pct(he$nb_lo), nb_hi = pct(he$nb_hi), nb_p = he$nb_p, nb_pH = he$nb_p_holm,
               nb_theta = he$nb_theta, pois_disp = he$pois_dispersion, nb_disp = he$nb_dispersion, nb_singular = he$nb_singular,
               rob_effect = pct(he$rob_effect), rob_pH = he$rob_p_holm, loglmm_effect = pct(he$lmm_effect), loglmm_pH = he$lmm_p_holm,
               lmm_lo = pct(he$lmm_lo), lmm_hi = pct(he$lmm_hi), lmm_singular = he$lmm_singular))
ag <- mc("results/hierarchical_freq/agreement.csv"); be <- mc("results/hierarchical_freq/agreement_by_experiment.csv")
cnt <- he[he$outcome %in% c("output tokens", "total tokens"), ]
blk("B30", "Hierarchical vs task-level Holm decisions: agreement by experiment for the reported model, the robust check, and the log LMM (token outcomes); fit counts",
    "results/hierarchical_freq/agreement_by_experiment.csv", be)
blk("B30b", "Count-model fit summary (negative binomial for token counts): fits, convergence, singularity, backup use, Poisson and NB dispersion ratios",
    "results/hierarchical_freq/estimates.csv",
    { mo <- cnt[cnt$family == "main" & cnt$outcome == "output tokens", ]; mt <- cnt[cnt$family == "main" & cnt$outcome == "total tokens", ]
    data.frame(item = c("count fits", "NB converged", "NB singular", "backup used", "Poisson dispersion min", "Poisson dispersion max",
                        "Poisson dispersion, main output tokens, min", "Poisson dispersion, main output tokens, max",
                        "Poisson dispersion, main total tokens, min", "Poisson dispersion, main total tokens, max",
                        "NB dispersion min", "NB dispersion max", "correctness fits, no variation"),
               n = c(nrow(cnt), sum(!is.na(cnt$nb_p)), sum(cnt$nb_singular %in% TRUE), sum(grepl("backup", cnt$count_method)),
                     min(cnt$pois_dispersion, na.rm = TRUE), max(cnt$pois_dispersion, na.rm = TRUE),
                     min(mo$pois_dispersion, na.rm = TRUE), max(mo$pois_dispersion, na.rm = TRUE),
                     min(mt$pois_dispersion, na.rm = TRUE), max(mt$pois_dispersion, na.rm = TRUE),
                     min(cnt$nb_dispersion, na.rm = TRUE), max(cnt$nb_dispersion, na.rm = TRUE), sum(grepl("^no variation", he$note)))) })
tst <- ag[ag$task_level_decision != "not testable" | ag$rep_decision != "not testable", ]
dis <- tst[!tst$rep_agrees | !tst$rob_agrees | !(tst$rep_same_direction %in% TRUE), ]
blk("B31", "Hierarchical vs task-level: every comparison in which the reported model or the robust check differs from the task-level decision, or the direction differs (Holm p; % for tokens, points for correctness)",
    "results/hierarchical_freq/agreement.csv",
    data.frame(family = dis$family, contrast = dis$contrast, model = dis$model, outcome = dis$outcome, task_level_effect = pct(dis$task_level_effect),
               task_level_pH = dis$task_level_p_holm, rep_method = substr(dis$rep_method, 1, 26), rep_effect = pct(dis$rep_effect), rep_pH = dis$rep_p_holm,
               rob_pH = dis$rob_p_holm, rep_agrees = dis$rep_agrees, rob_agrees = dis$rob_agrees, direction_agrees = dis$rep_same_direction))
fr <- ft[ft$scoring == "lenient" & ft$tgroup == "T4-T6" & !grepl("claude", ft$model), ]
fr$row <- c("cut off at the token cap" = "cut off at the output limit", "edit blocks: full script instead" = "whole script instead of edit blocks",
            "edit blocks: malformed markers" = "malformed edit markers", "edit blocks: none (other)" = "other",
            "edit blocks: SEARCH not found/unique" = "SEARCH text matches no line", "empty answer, reasoning used the budget" = "reasoning used the whole budget",
            "runs_fail: requested changes wrong" = "ran, requested changes wrong", "runtime error" = "other")[fr$category]
blk("B32", "Failed local runs on T4-T6 (main experiment, lenient): per table row, runs by arm and the model with the most runs (share of the row, both arms)",
    "results/failure_taxonomy/r1_main_summary.csv",
    do.call(rbind, lapply(split(fr, fr$row), function(x) { bm <- tapply(x$runs, x$model, sum); top <- names(which.max(bm))
      data.frame(row = x$row[1], control = sum(x$runs[x$arm == "control"]), treatment = sum(x$runs[x$arm == "treatment"]),
                 top_model = top, top_runs = max(bm), top_share_pct = pct(max(bm) / sum(x$runs))) })))
dm <- mc("results/truncation_damage_by_tier.csv")
blk("B33", "Original local runs damaged by the 4,096-token window, by model and tier (prompt cut, or answer cut with the whole prompt read)",
    "results/truncation_damage_by_tier.csv",
    rbind(dm, data.frame(model = "all", tier = "all", runs = sum(dm$runs), input_cut = sum(dm$input_cut),
                         answer_cut = sum(dm$answer_cut), damaged = sum(dm$damaged))))
bx <- mc("results/hierarchical_freq/boxcox.csv")
blk("B34", "Main experiment, output tokens: Box-Cox exponent per model and residual diagnostics of the linear mixed model on the raw scale, on the log scale, and of the negative-binomial model's randomized quantile residuals (skewness, excess kurtosis, Spearman rho of |residual| with the fitted value, Shapiro-Wilk p)",
    "results/hierarchical_freq/boxcox.csv", bx)
blk("B35", "Main experiment: relative change in the share of correct runs, treatment / control - 1 (task level)",
    "results/clustered/r1_{strict,lenient}_models.csv",
    data.frame(model = l$model, control = l$cor_ctrl, treatment = l$cor_treat, relative_pct = pct(l$cor_treat / l$cor_ctrl - 1),
               points = pct(l$cor_diff), strict_relative_pct = pct(s$cor_treat / s$cor_ctrl - 1)))
ic <- mc("results/interaction_checks/checks.csv")
blk("B36", "Arm x tier: permutation test of the tier effect on the task-level differences (primary since round 3), the pre-registered split-plot F (equal to the one-way F), Welch, Kruskal-Wallis, Fligner-Killeen, Shapiro-Wilk; Holm across models",
    "results/interaction_checks/checks.csv",
    ic[, c("set", "model", "outcome", "n_tasks", "F", "p_F", "p_welch", "p_perm", "p_kw", "p_fligner", "p_shapiro", "sd_min", "sd_max",
           "p_F_holm", "p_welch_holm", "p_perm_holm", "p_kw_holm")])
te <- mc("results/token_estimands/main.csv")
tb <- function(x) data.frame(model = x$model, group = x$group, quantity = x$quantity, n_tasks = x$n_tasks,
  typ = pct(x$typ_change), typ_lo = pct(x$typ_lo), typ_hi = pct(x$typ_hi), typ_p = x$typ_p, typ_pH = x$typ_p_holm,
  agg = pct(x$agg_change), agg_lo = pct(x$agg_lo), agg_hi = pct(x$agg_hi), agg_p = x$agg_p, agg_pH = x$agg_p_holm, up = x$tasks_up, down = x$tasks_down)
blk("B37", "Main experiment by tier group (Table of tokens, cost, and time by tier group): typical-task change (pre-registered sign-flip test) and aggregate change (permutation test of the ratio of totals), % with 95% CI and Holm p",
    "results/token_estimands/main.csv", tb(te[te$group != "all", ]))
cm <- aggregate(cbind(correct = run_status == "correct") ~ model + task_id + arm, mc("results/results_main_agentic_r1.csv"), mean)
blk("B38", "Main experiment: task x arm cells (per model) in which every run or no run was correct (separation for a logistic model)",
    "results/results_main_agentic_r1.csv",
    data.frame(cells = nrow(cm), all_or_none = sum(cm$correct %in% c(0, 1)), share_pct = pct(mean(cm$correct %in% c(0, 1)))))
icx <- ic[!is.na(ic$p_perm_holm), ]
dz <- function(p) ifelse(is.na(p), NA, p < 0.05)
blk("B39", "Interaction tests per model (Holm across models): decisions of the permutation test against the F test, Welch, and Kruskal-Wallis; then min/max Holm p of rejected and retained permutation tests",
    "results/interaction_checks/checks.csv",
    do.call(rbind, lapply(split(icx, icx$set), function(x) data.frame(set = x$set[1], tests = nrow(x),
      perm_reject = sum(dz(x$p_perm_holm)), F_agrees = sum(dz(x$p_F_holm) == dz(x$p_perm_holm)), welch_defined = sum(!is.na(x$p_welch_holm)),
      welch_agrees = sum(dz(x$p_welch_holm) == dz(x$p_perm_holm), na.rm = TRUE), kw_agrees = sum(dz(x$p_kw_holm) == dz(x$p_perm_holm)),
      max_pH_rejected = max(x$p_perm_holm[dz(x$p_perm_holm)]), min_pH_retained = min(x$p_perm_holm[!dz(x$p_perm_holm)])))))
blk("B40", "Hierarchical check: reported model vs robust check, and llama3.1's new-arm correctness effects",
    "results/hierarchical_freq/agreement.csv",
    { a <- ag[ag$rep_decision != "not testable" | ag$rob_decision != "not testable", ]
      l <- ag[ag$model == "llama3.1:latest" & ag$family != "main" & ag$outcome != "output tokens" & !ag$rep_agrees, ]
      data.frame(item = c("comparisons", "reported and robust agree", "token comparisons", "token: reported and robust agree",
                          "llama3.1 new-arm correctness: min reported pH", "max reported pH", "min robust pH", "max robust pH"),
                 value = c(nrow(a), sum(a$rep_decision == a$rob_decision), sum(a$outcome %in% c("output tokens", "total tokens")),
                           sum(a$rep_decision == a$rob_decision & a$outcome %in% c("output tokens", "total tokens")),
                           min(l$rep_p_holm), max(l$rep_p_holm), min(l$rob_p_holm), max(l$rob_p_holm))) })
blk("B41", "Main experiment, all 36 tasks (Table of tokens and cost): typical-task change (pre-registered sign-flip test, Holm across models) and aggregate change (permutation test of the ratio of totals, Holm across models), % with 95% CI",
    "results/token_estimands/main.csv", tb(te[te$group == "all", ]))
tn <- mc("results/token_estimands/new_arms.csv")
blk("B42", "New arms, output tokens, both estimands (typical task with the pre-registered test; aggregate with the permutation test), % with 95% CI; local confirmatory with Holm, Claude exploratory nominal",
    "results/token_estimands/new_arms.csv",
    data.frame(experiment = tn$experiment, contrast = tn$contrast, model = tn$model, scope = tn$scope, typ = pct(tn$typ_change), typ_lo = pct(tn$typ_lo),
               typ_hi = pct(tn$typ_hi), typ_p = tn$typ_p, typ_pH = tn$typ_p_holm, agg = pct(tn$agg_change), agg_lo = pct(tn$agg_lo), agg_hi = pct(tn$agg_hi),
               agg_p = tn$agg_p, agg_pH = tn$agg_p_holm))
tt <- mc("results/tokens_cost/r1_tiers_total.csv")
blk("B43", "Main experiment by tier (descriptive, six tasks per cell): aggregate change in total tokens and in output tokens, %",
    "results/tokens_cost/r1_tiers_total.csv",
    data.frame(model = tt$model, tier = tt$tier, total_pct = pct(tt$total_tokens_api_change), out_pct = pct(tt$out_tokens_change)))
tl <- mc("results/interaction_checks/tier_limits.csv")
blk("B44", "Limits of per-tier inference (six tasks per tier): smallest attainable two-sided sign-flip p, its Holm value over six tiers, the MDE multiplier in SDs of the task-level differences, and the per-tier MDE per model in natural units",
    "results/interaction_checks/tier_limits.csv",
    data.frame(model = tl$model, outcome = tl$outcome, p_min = tl$p_min_two_sided, p_min_holm6 = tl$p_min_holm6, mde_sd_mult = tl$mde_multiplier_sd,
               sd_within = tl$sd_within_tier, mde = tl$mde_natural, unit = tl$mde_unit))

sc <- mc("results/scale/skewness.csv")
blk("B45", "Main experiment, run level: skewness (moment coefficient) of each outcome on the raw scale and on the log scale (log(count + 1) for tokens, log for seconds and cost), per model; FileMark round 4",
    "results/scale/skewness.csv",
    data.frame(model = sc$model, outcome = sc$outcome, n_runs = sc$n_runs, raw_skew = round(sc$raw_skew, 2), log_skew = round(sc$log_skew, 2)))
cs <- mc("results/tokens_cost/r1_cost_tokenizer_sensitivity.csv")
blk("B46", "Hosted cost via the API with the task prompt counted 1.0 (as reported), 1.3, or 1.5 times higher (tokenizer sensitivity): typical-task and aggregate change, %, and the prompt's mean share of the cost; FileMark round 4",
    "results/tokens_cost/r1_cost_tokenizer_sensitivity.csv",
    data.frame(model = cs$model, group = cs$group, prompt_factor = cs$prompt_factor, typ_pct = pct(cs$typ_change), agg_pct = pct(cs$agg_change),
               prompt_share = round(cs$prompt_share_of_cost, 2)))

hdr <- c("# paper_numbers_r1.txt: claim ledger for tosem_main_r1.tex (generated by R/paper_numbers_r1.R;",
         "# do not edit by hand). Percentages are % change or percentage points as labelled.", "")

# ---- letters round 2 (2026-11-10): the MDE in both directions and the t-quantile constants ----------
pw <- mc("results/power/r1_lenient_power.csv")
pw <- pw[pw$tasks == "all" & pw$outcome == "output tokens (log ratio)", ]
tm <- mc("results/token_estimands/main.csv")
tm <- tm[tm$group == "all" & tm$quantity == "output tokens", ]
m <- match(pw$model, tm$model)
blk("B47", "Minimum detectable effect of output tokens (main experiment, 36 tasks) on the log scale and as a percent increase and a percent decrease (the MDE is symmetric on the log scale), with the observed typical-task log change and its ratio to the MDE",
    "results/power/r1_lenient_power.csv; results/token_estimands/main.csv",
    data.frame(model = pw$model, mde_log = pw$mde, mde_up_pct = pct(exp(pw$mde) - 1), mde_down_pct = pct(1 - exp(-pw$mde)),
               typ_log_change = log(1 + tm$typ_change[m]), typ_pct = pct(tm$typ_change[m]),
               ratio_to_mde = abs(log(1 + tm$typ_change[m])) / pw$mde))
tq <- data.frame(n_tasks = c(36, 18))
tq$t_975 <- qt(0.975, tq$n_tasks - 1); tq$t_80 <- qt(0.80, tq$n_tasks - 1); tq$t_sum <- tq$t_975 + tq$t_80
tq$p_two_sided <- 2 * (1 - pt(tq$t_sum, tq$n_tasks - 1))
blk("B48", "The t-quantile constants of the MDE formula (alpha 0.05 two-sided, power 0.80) and the two-sided p at which an estimate equals its MDE: with the observed standard deviation, the comparison of a tested effect with its MDE restates its p-value",
    "qt and pt (base R)", tq)

writeLines(c(hdr, out), "results/paper_numbers_r1.txt")
cat(sprintf("wrote results/paper_numbers_r1.txt (%d blocks)\n", sum(grepl("^### ", out))))
