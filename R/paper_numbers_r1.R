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

# ---- author's review rounds 1 and 2 (2026-10-22, 2026-10-23) ----------------------
# The hierarchical check is the frequentist version (R/analyze_hierarchical_freq.R, no prior,
# Kenward-Roger tests, CR2 cluster-robust check); the blme version in results/hierarchical/
# is superseded and no longer cited.
he <- mc("results/hierarchical_freq/estimates.csv")
blk("B29", "Hierarchical robustness check (frequentist, added, not pre-registered): lme4 REML with random task intercept and arm slope, Kenward-Roger test; CR2 cluster-robust check (OLS with task fixed effects); tokens as % change in the geometric mean, correctness as points",
    "results/hierarchical_freq/estimates.csv",
    data.frame(family = he$family, contrast = he$contrast, model = he$model, outcome = he$outcome,
               effect = pct(he$effect), ci_lo = pct(he$ci_lo), ci_hi = pct(he$ci_hi), ddf = he$ddf_kr, p_kr = he$p_kr,
               p_kr_holm = he$p_kr_holm, singular = he$singular, boundary = he$boundary, effect_cr2 = pct(he$effect_cr2),
               df_cr2 = he$df_cr2, p_cr2_holm = he$p_cr2_holm, note = substr(he$note, 1, 24)))
ag <- mc("results/hierarchical_freq/agreement.csv"); be <- mc("results/hierarchical_freq/agreement_by_experiment.csv")
fitted <- he[!is.na(he$singular), ]
blk("B30", "Hierarchical vs task-level Holm decisions: agreement by experiment (Kenward-Roger and CR2), fit counts",
    "results/hierarchical_freq/{agreement_by_experiment,estimates}.csv",
    rbind(be[, c("experiment", "testable", "kr_decisions_agree", "kr_directions_agree", "kr_directions_comparable", "cr2_testable",
                 "cr2_decisions_agree", "cr2_directions_agree", "kr_tests_failed", "singular_fits", "fits")],
          data.frame(experiment = c("fits with convergence warnings", "singular: correlation at +-1", "singular: variance at zero", "correctness fits, no variation"),
                     testable = c(sum(grepl("^warning", fitted$note)), sum(fitted$singular & fitted$boundary == "correlation at +-1"),
                                  sum(fitted$singular & grepl("variance at zero", fitted$boundary)), sum(grepl("^no variation", he$note))),
                     kr_decisions_agree = NA, kr_directions_agree = NA, kr_directions_comparable = NA, cr2_testable = NA,
                     cr2_decisions_agree = NA, cr2_directions_agree = NA, kr_tests_failed = NA, singular_fits = NA, fits = NA)))
dis <- ag[(!ag$kr_agrees & !ag$kr_failed) | !ag$cr2_agrees | !(ag$kr_same_direction %in% TRUE) & !is.na(ag$kr_same_direction) | ag$kr_failed, ]
blk("B31", "Hierarchical vs task-level: every disagreement in decision or direction, and the failed Kenward-Roger test (Holm p; % for tokens, points for correctness)",
    "results/hierarchical_freq/agreement.csv",
    data.frame(family = dis$family, contrast = dis$contrast, model = dis$model, outcome = dis$outcome,
               task_level_effect = pct(dis$task_level_effect), task_level_pH = dis$task_level_p_holm,
               kr_effect = pct(dis$kr_effect), kr_pH = dis$kr_p_holm, cr2_pH = dis$cr2_p_holm, kr_failed = dis$kr_failed,
               kr_agrees = dis$kr_agrees, cr2_agrees = dis$cr2_agrees, direction_agrees = dis$kr_same_direction))
tokd <- fitted[fitted$outcome == "output tokens", ]
blk("B34", "Hierarchical model diagnostics (frequentist fits): residual skewness, excess kurtosis, |residual| vs fitted Spearman rho, Shapiro-Wilk p of random effects; token fits and all fits",
    "results/hierarchical_freq/estimates.csv",
    data.frame(set = c("token fits", "all fits"),
               n = c(nrow(tokd), nrow(fitted)),
               skew_min = c(min(tokd$resid_skew), min(fitted$resid_skew)), skew_max = c(max(tokd$resid_skew), max(fitted$resid_skew)),
               exkurt_min = c(min(tokd$resid_exkurt), min(fitted$resid_exkurt)), exkurt_max = c(max(tokd$resid_exkurt), max(fitted$resid_exkurt)),
               exkurt_over_3 = c(sum(tokd$resid_exkurt > 3), sum(fitted$resid_exkurt > 3)),
               rho_min = c(min(tokd$hetero_rho), min(fitted$hetero_rho, na.rm = TRUE)), rho_max = c(max(tokd$hetero_rho), max(fitted$hetero_rho, na.rm = TRUE)),
               abs_rho_over_0.3 = c(sum(abs(tokd$hetero_rho) > 0.3), sum(abs(fitted$hetero_rho) > 0.3, na.rm = TRUE)),
               sw_int_below_0.05 = c(sum(tokd$sw_p_intercepts < 0.05, na.rm = TRUE), sum(fitted$sw_p_intercepts < 0.05, na.rm = TRUE)),
               sw_slope_below_0.05 = c(sum(tokd$sw_p_slopes < 0.05, na.rm = TRUE), sum(fitted$sw_p_slopes < 0.05, na.rm = TRUE))))
blk("B35", "Main experiment: relative change in the share of correct runs, treatment / control - 1 (task level)",
    "results/clustered/r1_{strict,lenient}_models.csv",
    data.frame(model = l$model, control = l$cor_ctrl, treatment = l$cor_treat, relative_pct = pct(l$cor_treat / l$cor_ctrl - 1),
               points = pct(l$cor_diff), strict_relative_pct = pct(s$cor_treat / s$cor_ctrl - 1)))
ic <- mc("results/interaction_checks/checks.csv")
blk("B36", "Arm x tier interaction: one-way ANOVA of task-level differences (equals the split-plot test) and its checks (Welch, permutation, Kruskal-Wallis, Fligner-Killeen, Shapiro-Wilk), with Holm across models",
    "results/interaction_checks/checks.csv",
    ic[, c("set", "model", "outcome", "n_tasks", "F", "p_F", "p_welch", "p_perm", "p_kw", "p_fligner", "p_shapiro", "sd_min", "sd_max",
           "p_F_holm", "p_welch_holm", "p_perm_holm", "p_kw_holm")])
tc <- mc("results/tokens_cost/r1_contrasts_ci.csv")
blk("B37", "Main experiment by tier group, all models (Table 5): change in output tokens, total tokens as run, cost as run, cost via API, seconds per call; % with 95% CI and Holm p; seconds per arm",
    "results/tokens_cost/r1_contrasts_ci.csv",
    data.frame(model = tc$model, tgroup = tc$tgroup,
               out = pct(tc$out_tokens_change), out_lo = pct(tc$out_tokens_ci_lo), out_hi = pct(tc$out_tokens_ci_hi), out_pH = tc$out_tokens_p_holm,
               tot = pct(tc$total_tokens_as_run_change), tot_lo = pct(tc$total_tokens_as_run_ci_lo), tot_hi = pct(tc$total_tokens_as_run_ci_hi), tot_pH = tc$total_tokens_as_run_p_holm,
               cost = pct(tc$cost_cli_change), cost_lo = pct(tc$cost_cli_ci_lo), cost_hi = pct(tc$cost_cli_ci_hi), cost_pH = tc$cost_cli_p_holm,
               api = pct(tc$cost_api_change), api_lo = pct(tc$cost_api_ci_lo), api_hi = pct(tc$cost_api_ci_hi), api_pH = tc$cost_api_p_holm,
               sec = pct(tc$time_sec_change), sec_lo = pct(tc$time_sec_ci_lo), sec_hi = pct(tc$time_sec_ci_hi), sec_pH = tc$time_sec_p_holm,
               sec_c = tc$time_sec_control, sec_t = tc$time_sec_treatment))
cm <- aggregate(cbind(correct = run_status == "correct") ~ model + task_id + arm, mc("results/results_main_agentic_r1.csv"), mean)
blk("B38", "Main experiment: task x arm cells (per model) in which every run or no run was correct (separation for a logistic model)",
    "results/results_main_agentic_r1.csv",
    data.frame(cells = nrow(cm), all_or_none = sum(cm$correct %in% c(0, 1)), share_pct = pct(mean(cm$correct %in% c(0, 1)))))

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

icx <- ic[!is.na(ic$p_F_holm), ]
dz <- function(p) ifelse(is.na(p), NA, p < 0.05)
blk("B39", "Interaction tests per model (Holm across models): decisions of the F test against Welch, permutation, and Kruskal-Wallis; then min/max Holm p of rejected and retained F tests",
    "results/interaction_checks/checks.csv",
    do.call(rbind, lapply(split(icx, icx$set), function(x) data.frame(set = x$set[1], tests = nrow(x),
      F_reject = sum(dz(x$p_F_holm)), welch_defined = sum(!is.na(x$p_welch_holm)), welch_agrees = sum(dz(x$p_welch_holm) == dz(x$p_F_holm), na.rm = TRUE),
      perm_agrees = sum(dz(x$p_perm_holm) == dz(x$p_F_holm)), kw_agrees = sum(dz(x$p_kw_holm) == dz(x$p_F_holm)),
      max_pH_rejected = max(x$p_F_holm[dz(x$p_F_holm)]), min_pH_retained = min(x$p_F_holm[!dz(x$p_F_holm)])))))
blk("B40", "Hierarchical check: Kenward-Roger vs CR2 decisions, and singular or warned fits whose KR decision differs from CR2",
    "results/hierarchical_freq/agreement.csv",
    { a <- ag[!ag$kr_failed & !(ag$kr_decision == "not testable" & ag$cr2_decision == "not testable"), ]
      sg <- a[a$singular %in% TRUE, ]
      data.frame(item = c("comparisons (KR computed)", "KR and CR2 agree", "singular fits compared", "singular fits: KR and CR2 agree",
                          "llama3.1 new-arm correctness: min KR pH", "max KR pH", "min CR2 pH", "max CR2 pH"),
                 value = c(nrow(a), sum(a$kr_decision == a$cr2_decision), nrow(sg), sum(sg$kr_decision == sg$cr2_decision),
                           { l <- ag[ag$model == "llama3.1:latest" & ag$family != "main" & !ag$kr_agrees & !ag$kr_failed, ]; c(min(l$kr_p_holm), max(l$kr_p_holm), min(l$cr2_p_holm), max(l$cr2_p_holm)) })) })

hdr <- c("# paper_numbers_r1.txt: claim ledger for tosem_main_r1.tex (generated by R/paper_numbers_r1.R;",
         "# do not edit by hand). Percentages are % change or percentage points as labelled.", "")
writeLines(c(hdr, out), "results/paper_numbers_r1.txt")
cat(sprintf("wrote results/paper_numbers_r1.txt (%d blocks)\n", sum(grepl("^### ", out))))
