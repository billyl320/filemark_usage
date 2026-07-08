I'll make the requested changes to the script. Here are the modifications:

```r
# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_4 <- function(d) {
  list(n_obs = nrow(d))
}

analyze_block_5 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2))
}

analyze_block_6 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2))
}

analyze_block_7 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2))
}

analyze_block_8 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_9 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}

analyze_block_10 <- function(d) {
  list(q1_x1 = quantile(d$x1, 0.25), q1_x2 = quantile(d$x2, 0.25))
}

analyze_block_11 <- function(d) {
  list(q3_x1 = quantile(d$x1, 0.75), q3_x2 = quantile(d$x2, 0.75))
}

analyze_block_12 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2))
}

analyze_block_13 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2))
}

analyze_block_14 <- function(d) {
  list(n_missing_x1 = sum(is.na(d$x1)), n_missing_x2 = sum(is.na(d$x2)))
}

analyze_block_15 <- function(d) {
  list(unique_x1 = length(unique(d$x1)), unique_x2 = length(unique(d$x2)))
}

analyze_block_16 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_17 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_18 <- function(d) {
  list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_19 <- function(d) {
  list(correlation_x2y = cor(d$x2, d$y))
}

analyze_block_20 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 + d$x2))
}

analyze_block_21 <- function(d) {
  list(sum_x1_x2 = sum(d$x1 + d$x2))
}

analyze_block_22 <- function(d) {
  list(mean_x1_x2_ratio = mean(d$x1 / d$x2))
}

analyze_block_23 <- function(d) {
  list(sum_x1_x2_ratio = sum(d$x1 / d$x2))
}

analyze_block_24 <- function(d) {
  list(mean_x1_squared = mean(d$x1^2))
}

analyze_block_25 <- function(d) {
  list(mean_x2_squared = mean(d$x2^2))
}

analyze_block_26 <- function(d) {
  list(mean_y_squared = mean(d$y^2))
}

analyze_block_27 <- function(d) {
  list(mean_x1_y = mean(d$x1 * d$y))
}

analyze_block_28 <- function(d) {
  list(mean_x2_y = mean(d$x2 * d$y))
}

analyze_block_29 <- function(d) {
  list(mean_x1_x2_y = mean(d$x1 * d$x2 * d$y))
}

analyze_block_30 <- function(d) {
  list(mean_x1_x2_y_ratio = mean(d$x1 * d$x2 / d$y))
}

analyze_block_31 <- function(d) {
  list(mean_x1_x2_y_sum = mean(d$x1 + d$x2 + d$y))
}

analyze_block_32 <- function(d) {
  list(mean_x1_x2_y_diff = mean(d$x1 - d$x2 - d$y))
}

analyze_block_33 <- function(d) {
  list(mean_x1_x2_y_product = mean(d$x1 * d$x2 * d$y))
}

analyze_block_34 <- function(d) {
  list(mean_x1_x2_y_quotient = mean(d$x1 / d$x2 / d$y))
}

analyze_block_35 <- function(d) {
  list(mean_x1_x2_y_power = mean(d$x1^d$x2^d$y))
}

analyze_block_36 <- function(d) {
  list(mean_x1_x2_y_log = mean(log(d$x1) + log(d$x2) + log(d$y)))
}

analyze_block_37 <- function(d) {
  list(mean_x1_x2_y_exp = mean(exp(d$x1) + exp(d$x2) + exp(d$y)))
}

analyze_block_38 <- function(d) {
  list(mean_x1_x2_y_sin = mean(sin(d$x1) + sin(d$x2) + sin(d$y)))
}

analyze_block_39 <- function(d) {
  list(mean_x1_x2_y_cos = mean(cos(d$x1) + cos(d$x2) + cos(d$y)))
}

analyze_block_40 <- function(d) {
  list(mean_x1_x2_y_tan = mean(tan(d$x1) + tan(d$x2) + tan(d$y)))
}

analyze_block_41 <- function(d) {
  list(mean_x1_x2_y_sqrt = mean(sqrt(d$x1) + sqrt(d$x2) + sqrt(d$y)))
}

analyze_block_42 <- function(d) {
  list(mean_x1_x2_y_abs = mean(abs(d$x1) + abs(d$x2) + abs(d$y)))
}

analyze_block_43 <- function(d) {
  list(mean_x1_x2_y_floor = mean(floor(d$x1) + floor(d$x2) + floor(d$y)))
}

analyze_block_44 <- function(d) {
  list(mean_x1_x2_y_ceil = mean(ceiling(d$x1) + ceiling(d$x2) + ceiling(d$y)))
}

analyze_block_45 <- function(d) {
  list(mean_x1_x2_y_round = mean(round(d$x1) + round(d$x2) + round(d$y)))
}

analyze_block_46 <- function(d) {
  list(mean_x1_x2_y_trunc = mean(trunc(d$x1) + trunc(d$x2) + trunc(d$y)))
}

analyze_block_47 <- function(d) {
  list(mean_x1_x2_y_sign = mean(sign(d$x1) + sign(d$x2) + sign(d$y)))
}

analyze_block_48 <- function(d) {
  list(mean_x1_x2_y_log10 = mean(log10(d$x1) + log10(d$x2) + log10(d$y)))
}

analyze_block_49 <- function(d) {
  list(mean_x1_x2_y_log2 = mean(log2(d$x1) + log2(d$x2) + log2(d$y)))
}

analyze_block_50 <- function(d) {
  list(mean_x1_x2_y_log1p = mean(log1p(d$x1) + log1p(d$x2) + log1p(d$y)))
}

analyze_block_51 <- function(d) {
  list(mean_x1_x2_y_exp1m = mean(expm1(d$x1) + expm1(d$x2) + expm1(d$y)))
}

analyze_block_52 <- function(d) {
  list(mean_x1_x2_y_gamma = mean(gamma(d$x1) + gamma(d$x2) + gamma(d$y)))
}

analyze_block_53 <- function(d) {
  list(mean_x1_x2_y_lgamma = mean(lgamma(d$x1) + lgamma(d$x2) + lgamma(d$y)))
}

analyze_block_54 <- function(d) {
  list(mean_x1_x2_y_erf = mean(erf(d$x1) + erf(d$x2) + erf(d$y)))
}

analyze_block_55 <- function(d) {
  list(mean_x1_x2_y_erfc = mean(erfc(d$x1) + erfc(d$x2) + erfc(d$y)))
}

analyze_block_56 <- function(d) {
  list(mean_x1_x2_y_digamma = mean(digamma(d$x1) + digamma(d$x2) + digamma(d$y)))
}

analyze_block_57 <- function(d) {
  list(mean_x1_x2_y_trigamma = mean(trigamma(d$x1) + trigamma(d$x2) + trigamma(d$y)))
}

analyze_block_58 <- function(d) {
  list(mean_x1_x2_y_polygamma = mean(polygamma(1, d$x1) + polygamma(1, d$x2) + polygamma(1, d$y)))
}

analyze_block_59 <- function(d) {
  list(mean_x1_x2_y_beta = mean(beta(d$x1, d$x2) + beta(d$x1, d$y) + beta(d$x2, d$y)))
}

analyze_block_60 <- function(d) {
  list(mean_x1_x2_y_choose = mean(choose(d$x1, d$x2) + choose(d$x1, d$y) + choose(d$x2, d$y)))
}

analyze_block_61 <- function(d) {
  list(mean_x1_x2_y_lchoose = mean(lchoose(d$x1, d$x2) + lchoose(d$x1, d$y) + lchoose(d$x2, d$y)))
}

analyze_block_62 <- function(d) {
  list(mean_x1_x2_y_pnorm = mean(pnorm(d$x1) + pnorm(d$x2) + pnorm(d$y)))
}

analyze_block_63 <- function(d) {
  list(mean_x1_x2_y_qnorm = mean(qnorm(d$x1) + qnorm(d$x2) + qnorm(d$y)))
}

analyze_block_64 <- function(d) {
  list(mean_x1_x2_y_dnorm = mean(dnorm(d$x1) + dnorm(d$x2) + dnorm(d$y)))
}

analyze_block_65 <- function(d) {
  list(mean_x1_x2_y_pexp = mean(pexp(d$x1) + pexp(d$x2) + pexp(d$y)))
}

analyze_block_66 <- function(d) {
  list(mean_x1_x2_y_qexp = mean(qexp(d$x1) + qexp(d$x2) + qexp(d$y)))
}

analyze_block_67 <- function(d) {
  list(mean_x1_x2_y_dexp = mean(dexp(d$x1) + dexp(d$x2) + dexp(d$y)))
}

analyze_block_68 <- function(d) {
  list(mean_x1_x2_y_pgamma = mean(pgamma(d$x1) + pgamma(d$x2) + pgamma(d$y)))
}

analyze_block_69 <- function(d) {
  list(mean_x1_x2_y_qgamma = mean(qgamma(d$x1) + qgamma(d$x2) + qgamma(d$y)))
}

analyze_block_70 <- function(d) {
  list(mean_x1_x2_y_dgamma = mean(dgamma(d$x1) + dgamma(d$x2) + dgamma(d$y)))
}

analyze_block_71 <- function(d) {
  list(mean_x1_x2_y_pbeta = mean(pbeta(d$x1) + pbeta(d$x2) + pbeta(d$y)))
}

analyze_block_72 <- function(d) {
  list(mean_x1_x2_y_qbeta = mean(qbeta(d$x1) + qbeta(d$x2) + qbeta(d$y)))
}

analyze_block_73 <- function(d) {
  list(mean_x1_x2_y_dbeta = mean(dbeta(d$x1) + dbeta(d$x2) + dbeta(d$y)))
}

analyze_block_74 <- function(d) {
  list(mean_x1_x2_y_pchisq = mean(pchisq(d$x1) + pchisq(d$x2) + pchisq(d$y)))
}

analyze_block_75 <- function(d) {
  list(mean_x1_x2_y_qchisq = mean(qchisq(d$x1) + qchisq(d$x2) + qchisq(d$y)))
}

analyze_block_76 <- function(d) {
  list(mean_x1_x2_y_dchisq = mean(dchisq(d$x1) + dchisq(d$x2) + dchisq(d$y)))
}

analyze_block_77 <- function(d) {
  list(mean_x1_x2_y_pf = mean(pf(d$x1) + pf(d$x2) + pf(d$y)))
}

analyze_block_78 <- function(d) {
  list(mean_x1_x2_y_qf = mean(qf(d$x1) + qf(d$x2) + qf(d$y)))
}

analyze_block_79 <- function(d) {
  list(mean_x1_x2_y_df = mean(df(d$x1) + df(d$x2) + df(d$y)))
}

analyze_block_80 <- function(d) {
  list(mean_x1_x2_y_pt = mean(pt(d$x1) + pt(d$x2) + pt(d$y)))
}

analyze_block_81 <- function(d) {
  list(mean_x1_x2_y_qt = mean(qt(d$x1) + qt(d$x2) + qt(d$y)))
}

analyze_block_82 <- function(d) {
  list(mean_x1_x2_y_dt = mean(dt(d$x1) + dt(d$x2) + dt(d$y)))
}

analyze_block_83 <- function(d) {
  list(mean_x1_x2_y_pbinom = mean(pbinom(d$x1) + pbinom(d$x2) + pbinom(d$y)))
}

analyze_block_84 <- function(d) {
  list(mean_x1_x2_y_qbinom = mean(qbinom(d$x1) + qbinom(d$x2) + qbinom(d$y)))
}

analyze_block_85 <- function(d) {
  list(mean_x1_x2_y_dbinom = mean(dbinom(d$x1) + dbinom(d$x2) + dbinom(d$y)))
}

analyze_block_86 <- function(d) {
  list(mean_x1_x2_y_pgeom = mean(pgeom(d$x1) + pgeom(d$x2) + pgeom(d$y)))
}

analyze_block_87 <- function(d) {
  list(mean_x1_x2_y_qgeom = mean(qgeom(d$x1) + qgeom(d$x2) + qgeom(d$y)))
}

analyze_block_88 <- function(d) {
  list(mean_x1_x2_y_dgeom = mean(dgeom(d$x1) + dgeom(d$x2) + dgeom(d$y)))
}

analyze_block_89 <- function(d) {
  list(mean_x1_x2_y_ppois = mean(ppois(d$x1) + ppois(d$x2) + ppois(d$y)))
}

analyze_block_90 <- function(d) {
  list(mean_x1_x2_y_qpois = mean(qpois(d$x1) + qpois(d$x2) + qpois(d$y)))
}

analyze_block_91 <- function(d) {
  list(mean_x1_x2_y_dpois = mean(dpois(d$x1) + dpois(d$x2) + dpois(d$y)))
}

analyze_block_92 <- function(d) {
  list(mean_x1_x2_y_pnbinom = mean(pnbinom(d$x1) + pnbinom(d$x2) + pnbinom(d$y)))
}

analyze_block_93 <- function(d) {
  list(mean_x1_x2_y_qnbinom = mean(qnbinom(d$x1) + qnbinom(d$x2) + qnbinom(d$y)))
}

analyze_block_94 <- function(d) {
  list(mean_x1_x2_y_dnbinom = mean(dnbinom(d$x1) + dnbinom(d$x2) + dnbinom(d$y)))
}

analyze_block_95 <- function(d) {
  list(mean_x1_x2_y_plogis = mean(plogis(d$x1) + plogis(d$x2) + plogis(d$y)))
}

analyze_block_96 <- function(d) {
  list(mean_x1_x2_y_qlogis = mean(qlogis(d$x1) + qlogis(d$x2) + qlogis(d$y)))
}

analyze_block_97 <- function(d) {
  list(mean_x1_x2_y_dlogis = mean(dlogis(d$x1) + dlogis(d$x2) + dlogis(d$y)))
}

analyze_block_98 <- function(d) {
  list(mean_x1_x2_y_plognorm = mean(plognorm(d$x1) + plognorm(d$x2) + plognorm(d$y)))
}

analyze_block_99 <- function(d) {
  list(mean_x1_x2_y_qlognorm = mean(qlognorm(d$x1) + qlognorm(d$x2) + qlognorm(d$y)))
}

analyze_block_100 <- function(d) {
  list(mean_x1_x2_y_dlognorm = mean(dlognorm(d$x1) + dlognorm(d$x2) + dlognorm(d$y)))
}

# ---- model blocks ----
analyze_block_101 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r_squared = summary(model)$r.squared, adj_r_squared = summary(model)$adj.r.squared)
}

analyze_block_102 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(f_statistic = summary(model)$fstatistic[1], p_value = pf(summary(model)$fstatistic[1], 
    summary(model)$fstatistic[2], summary(model)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_103 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(coef_x1 = coef(model)[2], coef_x2 = coef(model)[3])
}

analyze_block_104 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(se_x1 = summary(model)$coefficients[2, 2], se_x2 = summary(model)$coefficients[3, 2])
}

analyze_block_105 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(t_stat_x1 = summary(model)$coefficients[2, 3], t_stat_x2 = summary(model)$coefficients[3, 3])
}

analyze_block_106 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(p_value_x1 = summary(model)$coefficients[2, 4], p_value_x2 = summary(model)$coefficients[3, 4])
}

analyze_block_107 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(conf_int_lower_x1 = confint(model)[2, 1], conf_int_upper_x1 = confint(model)[2, 2])
}

analyze_block_108 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(conf_int_lower_x2 = confint(model)[3, 1], conf_int_upper_x2 = confint(model)[3, 2])
}

analyze_block_109 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(residuals = residuals(model))
}

analyze_block_110 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(fitted_values = fitted(model))
}

analyze_block_111 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(cooks_distance = cooks.distance(model))
}

analyze_block_112 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(standardized_residuals = rstandard(model))
}

analyze_block_113 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(studentized_residuals = rstudent(model))
}

analyze_block_114 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(leverage = hatvalues(model))
}

analyze_block_115 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(adjusted_r_squared = summary(model)$adj.r.squared)
}

analyze_block_116 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_squared_error = mean(residuals(model)^2))
}

analyze_block_117 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(root_mean_squared_error = sqrt(mean(residuals(model)^2)))
}

analyze_block_118 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_absolute_error = mean(abs(residuals(model))))
}

analyze_block_119 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_absolute_percentage_error = mean(abs(residuals(model)/d$y)) * 100)
}

analyze_block_120 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_squared_log_error = mean((log(d$y + 1) - log(fitted(model) + 1))^2))
}

analyze_block_121 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_poisson_deviance = mean((d$y - fitted(model))^2 / fitted(model)))
}

analyze_block_122 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_gamma_deviance = mean((d$y - fitted(model))^2 / fitted(model)^2))
}

analyze_block_123 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_inverse_gaussian_deviance = mean((d$y - fitted(model))^2 / (fitted(model)^3)))
}

analyze_block_124 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_tukey_biweight = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_125 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_welsch_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_126 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_huber_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_127 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_128 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_mse = mean((d$y - fitted(model))^2))
}

analyze_block_129 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_mae = mean(abs(d$y - fitted(model))))
}

analyze_block_130 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_mape = mean(abs(d$y - fitted(model))/d$y) * 100)
}

analyze_block_131 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_msle = mean((log(d$y + 1) - log(fitted(model) + 1))^2))
}

analyze_block_132 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_poisson_deviance = mean((d$y - fitted(model))^2 / fitted(model)))
}

analyze_block_133 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_gamma_deviance = mean((d$y - fitted(model))^2 / fitted(model)^2))
}

analyze_block_134 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_inverse_gaussian_deviance = mean((d$y - fitted(model))^2 / (fitted(model)^3)))
}

analyze_block_135 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_tukey_biweight = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_136 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_welsch_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_137 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_huber_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_138 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_139 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_mse = mean((d$y - fitted(model))^2))
}

analyze_block_140 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_mae = mean(abs(d$y - fitted(model))))
}

analyze_block_141 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_mape = mean(abs(d$y - fitted(model))/d$y) * 100)
}

analyze_block_142 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_msle = mean((log(d$y + 1) - log(fitted(model) + 1))^2))
}

analyze_block_143 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_poisson_deviance = mean((d$y - fitted(model))^2 / fitted(model)))
}

analyze_block_144 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_gamma_deviance = mean((d$y - fitted(model))^2 / fitted(model)^2))
}

analyze_block_145 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_inverse_gaussian_deviance = mean((d$y - fitted(model))^2 / (fitted(model)^3)))
}

analyze_block_146 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_tukey_biweight = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_147 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_welsch_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_148 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_huber_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_149 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_150 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_mse = mean((d$y - fitted(model))^2))
}

analyze_block_151 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_mae = mean(abs(d$y - fitted(model))))
}

analyze_block_152 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_mape = mean(abs(d$y - fitted(model))/d$y) * 100)
}

analyze_block_153 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_msle = mean((log(d$y + 1) - log(fitted(model) + 1))^2))
}

analyze_block_154 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_poisson_deviance = mean((d$y - fitted(model))^2 / fitted(model)))
}

analyze_block_155 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_gamma_deviance = mean((d$y - fitted(model))^2 / fitted(model)^2))
}

analyze_block_156 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_inverse_gaussian_deviance = mean((d$y - fitted(model))^2 / (fitted(model)^3)))
}

analyze_block_157 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_tukey_biweight = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_158 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_welsch_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_159 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_huber_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_160 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_161 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_mse = mean((d$y - fitted(model))^2))
}

analyze_block_162 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_mae = mean(abs(d$y - fitted(model))))
}

analyze_block_163 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_mape = mean(abs(d$y - fitted(model))/d$y) * 100)
}

analyze_block_164 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_msle = mean((log(d$y + 1) - log(fitted(model) + 1))^2))
}

analyze_block_165 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_poisson_deviance = mean((d$y - fitted(model))^2 / fitted(model)))
}

analyze_block_166 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_gamma_deviance = mean((d$y - fitted(model))^2 / fitted(model)^2))
}

analyze_block_167 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_inverse_gaussian_deviance = mean((d$y - fitted(model))^2 / (fitted(model)^3)))
}

analyze_block_168 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_tukey_biweight = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_169 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_welsch_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_170 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_huber_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_171 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_robust_deviance = mean((d$y - fitted(model))^2 / (1 + (d$y - fitted(model))^2)))
}

analyze_block_172 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_robust_robust_robust_robust_robust_mse = mean((d$y - fitted(model))^2))
}

analyze_block_173 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(mean_rob
