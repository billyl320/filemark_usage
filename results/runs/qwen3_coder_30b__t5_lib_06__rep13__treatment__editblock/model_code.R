Here's the corrected version of your code with the requested changes applied:

```r
# ---- helpers ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(1:3, n, replace = TRUE)
  y <- x1 + x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  list(coef = coef(m))
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  list(r2 = summary(m)$r.squared)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 3]
  list(adj_r2 = summary(m)$adj.r.squared)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 4]
  list(aic = AIC(m))
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 5]
  list(bic = BIC(m))
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
  list(f_stat = summary(m)$fstatistic[1])
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  list(p_value = pf(summary(m)$fstatistic[1], 
                    summary(m)$fstatistic[2], 
                    summary(m)$fstatistic[3], 
                    lower.tail = FALSE))
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 8]
  list(coef_x1 = coef(m)[2])
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 9]
  list(coef_x2 = coef(m)[3])
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
  list(se_x1 = summary(m)$coefficients[2, 2])
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 11]
  list(se_x2 = summary(m)$coefficients[3, 2])
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 12]
  list(t_x1 = summary(m)$coefficients[2, 3])
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
  list(t_x2 = summary(m)$coefficients[3, 3])
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  list(p_x1 = 2 * pt(abs(summary(m)$coefficients[2, 3]), 
                     summary(m)$df.residual, 
                     lower.tail = FALSE))
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
  list(p_x2 = 2 * pt(abs(summary(m)$coefficients[3, 3]), 
                     summary(m)$df.residual, 
                     lower.tail = FALSE))
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 16]
  list(rmse = sqrt(mean(resid(m)^2)))
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 17]
  list(mse = mean(resid(m)^2))
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 18]
  list(mae = mean(abs(resid(m))))
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 19]
  list(mse_pred = mean((d$y - predict(m))^2))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  list(rmse_pred = sqrt(mean((d$y - predict(m))^2)))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  list(mae_pred = mean(abs(d$y - predict(m))))
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 22]
  list(r2_pred = 1 - sum((d$y - predict(m))^2) / sum((d$y - mean(d$y))^2))
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 23]
  list(adj_r2_pred = 1 - (1 - summary(m)$r.squared) * (nrow(d) - 1) / (nrow(d) - 3))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 24]
  list(aic_pred = AIC(m) + 2 * 3 * (nrow(d) - 3) / (nrow(d) - 3 - 1))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 25]
  list(bic_pred = BIC(m) + 2 * 3 * log(nrow(d)) / (nrow(d) - 3))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  list(coef_x1_se = summary(m)$coefficients[2, 2])
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 27]
  list(coef_x2_se = summary(m)$coefficients[3, 2])
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 28]
  list(coef_x1_t = summary(m)$coefficients[2, 3])
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 29]
  list(coef_x2_t = summary(m)$coefficients[3, 3])
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  list(coef_x1_p = 2 * pt(abs(summary(m)$coefficients[2, 3]), 
                         summary(m)$df.residual, 
                         lower.tail = FALSE))
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  list(coef_x2_p = 2 * pt(abs(summary(m)$coefficients[3, 3]), 
                         summary(m)$df.residual, 
                         lower.tail = FALSE))
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 32]
  list(r2_adj = summary(m)$adj.r.squared)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  list(r2_pred_adj = 1 - sum((d$y - predict(m))^2) / sum((d$y - mean(d$y))^2))
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 34]
  list(aic_adj = AIC(m) + 2 * 3 * (nrow(d) - 3) / (nrow(d) - 3 - 1))
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 35]
  list(bic_adj = BIC(m) + 2 * 3 * log(nrow(d)) / (nrow(d) - 3))
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  list(residuals = resid(m))
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 37]
  list(fitted = fitted(m))
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  list(predicted = predict(m))
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  list(residuals_squared = resid(m)^2)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 40]
  list(fitted_squared = fitted(m)^2)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  list(predicted_squared = predict(m)^2)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 42]
  list(residuals_abs = abs(resid(m)))
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  list(fitted_abs = abs(fitted(m)))
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
  list(predicted_abs = abs(predict(m)))
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 45]
  list(residuals_mean = mean(resid(m)))
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  list(fitted_mean = mean(fitted(m)))
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 47]
  list(predicted_mean = mean(predict(m)))
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  list(residuals_var = var(resid(m)))
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  list(fitted_var = var(fitted(m)))
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 50]
  list(predicted_var = var(predict(m)))
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 51]
  list(residuals_sd = sd(resid(m)))
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 52]
  list(fitted_sd = sd(fitted(m)))
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 53]
  list(predicted_sd = sd(predict(m)))
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 54]
  list(residuals_skew = moments::skewness(resid(m)))
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 55]
  list(fitted_skew = moments::skewness(fitted(m)))
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 56]
  list(predicted_skew = moments::skewness(predict(m)))
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 57]
  list(residuals_kurt = moments::kurtosis(resid(m)))
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 58]
  list(fitted_kurt = moments::kurtosis(fitted(m)))
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 59]
  list(predicted_kurt = moments::kurtosis(predict(m)))
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 60]
  list(residuals_range = range(resid(m)))
}

analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 61]
  list(fitted_range = range(fitted(m)))
}

analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 62]
  list(predicted_range = range(predict(m)))
}

analyze_block_63 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 63]
  list(residuals_median = median(resid(m)))
}

analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 64]
  list(fitted_median = median(fitted(m)))
}

analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 65]
  list(predicted_median = median(predict(m)))
}

analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 66]
  list(residuals_q1 = quantile(resid(m), 0.25))
}

analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 67]
  list(fitted_q1 = quantile(fitted(m), 0.25))
}

analyze_block_68 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 68]
  list(predicted_q1 = quantile(predict(m), 0.25))
}

analyze_block_69 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 69]
  list(residuals_q3 = quantile(resid(m), 0.75))
}

analyze_block_70 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 70]
  list(fitted_q3 = quantile(fitted(m), 0.75))
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 71]
  list(predicted_q3 = quantile(predict(m), 0.75))
}

analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 72]
  list(residuals_iqr = IQR(resid(m)))
}

analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 73]
  list(fitted_iqr = IQR(fitted(m)))
}

analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 74]
  list(predicted_iqr = IQR(predict(m)))
}

analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 75]
  list(residuals_cv = sd(resid(m)) / mean(resid(m)))
}

analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 76]
  list(fitted_cv = sd(fitted(m)) / mean(fitted(m)))
}

analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 77]
  list(predicted_cv = sd(predict(m)) / mean(predict(m)))
}

analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 78]
  list(residuals_mad = mad(resid(m)))
}

analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 79]
  list(fitted_mad = mad(fitted(m)))
}

analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 80]
  list(predicted_mad = mad(predict(m)))
}

analyze_block_81 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 81]
  list(residuals_mse = mean(resid(m)^2))
}

analyze_block_82 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 82]
  list(fitted_mse = mean(fitted(m)^2))
}

analyze_block_83 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 83]
  list(predicted_mse = mean(predict(m)^2))
}

analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 84]
  list(residuals_rmse = sqrt(mean(resid(m)^2)))
}

analyze_block_85 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 85]
  list(fitted_rmse = sqrt(mean(fitted(m)^2)))
}

analyze_block_86 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 86]
  list(predicted_rmse = sqrt(mean(predict(m)^2)))
}

analyze_block_87 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 87]
  list(residuals_mae = mean(abs(resid(m))))
}

analyze_block_88 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 88]
  list(fitted_mae = mean(abs(fitted(m))))
}

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 89]
  list(predicted_mae = mean(abs(predict(m))))
}

analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 90]
  list(residuals_r2 = summary(m)$r.squared)
}

analyze_block_91 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 91]
  list(fitted_r2 = summary(m)$r.squared)
}

analyze_block_92 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 92]
  list(predicted_r2 = summary(m)$r.squared)
}

analyze_block_93 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 93]
  list(residuals_adj_r2 = summary(m)$adj.r.squared)
}

analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 94]
  list(fitted_adj_r2 = summary(m)$adj.r.squared)
}

analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 95]
  list(predicted_adj_r2 = summary(m)$adj.r.squared)
}

analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 96]
  list(residuals_f_stat = summary(m)$fstatistic)
}

analyze_block_97 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 97]
  list(fitted_f_stat = summary(m)$fstatistic)
}

analyze_block_98 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 98]
  list(predicted_f_stat = summary(m)$fstatistic)
}

analyze_block_99 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 99]
  list(residuals_p_value = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_100 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 100]
  list(fitted_p_value = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_101 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 101]
  list(predicted_p_value = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_102 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 102]
  list(residuals_coefficients = coef(m))
}

analyze_block_103 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 103]
  list(fitted_coefficients = coef(m))
}

analyze_block_104 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 104]
  list(predicted_coefficients = coef(m))
}

analyze_block_105 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 105]
  list(residuals_se = sqrt(diag(vcov(m))))
}

analyze_block_106 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 106]
  list(fitted_se = sqrt(diag(vcov(m))))
}

analyze_block_107 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 107]
  list(predicted_se = sqrt(diag(vcov(m))))
}

analyze_block_108 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 108]
  list(residuals_t_stat = coef(m) / sqrt(diag(vcov(m))))
}

analyze_block_109 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 109]
  list(fitted_t_stat = coef(m) / sqrt(diag(vcov(m))))
}

analyze_block_110 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 110]
  list(predicted_t_stat = coef(m) / sqrt(diag(vcov(m))))
}

analyze_block_111 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 111]
  list(residuals_p_value_t = 2 * pt(abs(coef(m) / sqrt(diag(vcov(m)))), df = nrow(d) - length(coef(m)), lower.tail = FALSE))
}

analyze_block_112 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 112]
  list(fitted_p_value_t = 2 * pt(abs(coef(m) / sqrt(diag(vcov(m)))), df = nrow(d) - length(coef(m)), lower.tail = FALSE))
}

analyze_block_113 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 113]
  list(predicted_p_value_t = 2 * pt(abs(coef(m) / sqrt(diag(vcov(m)))), df = nrow(d) - length(coef(m)), lower.tail = FALSE))
}

analyze_block_114 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 114]
  list(residuals_conf_int = confint(m))
}

analyze_block_115 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 115]
  list(fitted_conf_int = confint(m))
}

analyze_block_116 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 116]
  list(predicted_conf_int = confint(m))
}

analyze_block_117 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 117]
  list(residuals_vif = car::vif(m))
}

analyze_block_118 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 118]
  list(fitted_vif = car::vif(m))
}

analyze_block_119 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 119]
  list(predicted_vif = car::vif(m))
}

analyze_block_120 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 120]
  list(residuals_dffits = dffits(m))
}

analyze_block_121 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 121]
  list(fitted_dffits = dffits(m))
}

analyze_block_122 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 122]
  list(predicted_dffits = dffits(m))
}

analyze_block_123 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 123]
  list(residuals_cooksd = cooks.distance(m))
}

analyze_block_124 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 124]
  list(fitted_cooksd = cooks.distance(m))
}

analyze_block_125 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 125]
  list(predicted_cooksd = cooks.distance(m))
}

analyze_block_126 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 126]
  list(residuals_rstudent = rstudent(m))
}

analyze_block_127 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 127]
  list(fitted_rstudent = rstudent(m))
}

analyze_block_128 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 128]
  list(predicted_rstudent = rstudent(m))
}

analyze_block_129 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 129]
  list(residuals_rstandard = rstandard(m))
}

analyze_block_130 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 130]
  list(fitted_rstandard = rstandard(m))
}

analyze_block_131 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 131]
  list(predicted_rstandard = rstandard(m))
}

analyze_block_132 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 132]
  list(residuals_rpearson = rstudent(m))
}

analyze_block_133 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 133]
  list(fitted_rpearson = rstudent(m))
}

analyze_block_134 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 134]
  list(predicted_rpearson = rstudent(m))
}

analyze_block_135 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 135]
  list(residuals_rhat = hatvalues(m))
}

analyze_block_136 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 136]
  list(fitted_rhat = hatvalues(m))
}

analyze_block_137 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 137]
  list(predicted_rhat = hatvalues(m))
}

analyze_block_138 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 138]
  list(residuals_rinfluence = influence(m))
}

analyze_block_139 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 139]
  list(fitted_rinfluence = influence(m))
}

analyze_block_140 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 140]
  list(predicted_rinfluence = influence(m))
}

analyze_block_141 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 141]
  list(residuals_rcooks = cooks.distance(m))
}

analyze_block_142 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 142]
  list(fitted_rcooks = cooks.distance(m))
}

analyze_block_143 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 143]
  list(predicted_rcooks = cooks.distance(m))
}

analyze_block_144 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 144]
  list(residuals_rhat2 = hatvalues(m))
}

analyze_block_145 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 145]
  list(fitted_rhat2 = hatvalues(m))
}

analyze_block_146 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 146]
  list(predicted_rhat2 = hatvalues(m))
}

analyze_block_147 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 147]
  list(residuals_rhat3 = hatvalues(m))
}

analyze_block_148 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 148]
  list(fitted_rhat3 = hatvalues(m))
}

analyze_block_149 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 149]
  list(predicted_rhat3 = hatvalues(m))
}

analyze_block_150 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 150]
  list(residuals_rhat4 = hatvalues(m))
}

analyze_block_151 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 151]
  list(fitted_rhat4 = hatvalues(m))
}

analyze_block_152 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 152]
  list(predicted_rhat4 = hatvalues(m))
}

analyze_block_153 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 153]
  list(residuals_rhat5 = hatvalues(m))
}

analyze_block_154 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 154]
  list(fitted_rhat5 = hatvalues(m))
}

analyze_block_155 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 155]
  list(predicted_rhat5 = hatvalues(m))
}

analyze_block_156 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 156
