Here's the modified script with the requested changes applied:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3))
}
analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3))
}
analyze_block_3 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2), cor_x1_x3 = cor(d$x1, d$x3), cor_x2_x3 = cor(d$x2, d$x3))
}
analyze_block_4 <- function(d) {
  list(n_obs = nrow(d))
}
analyze_block_5 <- function(d) {
  list(n_na_x1 = sum(is.na(d$x1)), n_na_x2 = sum(is.na(d$x2)), n_na_x3 = sum(is.na(d$x3)))
}
analyze_block_6 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2), sum_x3 = sum(d$x3))
}
analyze_block_7 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2), min_x3 = min(d$x3))
}
analyze_block_8 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2), max_x3 = max(d$x3))
}
analyze_block_9 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2), median_x3 = median(d$x3))
}
analyze_block_10 <- function(d) {
  list(q25_x1 = quantile(d$x1, 0.25), q25_x2 = quantile(d$x2, 0.25), q25_x3 = quantile(d$x3, 0.25))
}
analyze_block_11 <- function(d) {
  list(q75_x1 = quantile(d$x1, 0.75), q75_x2 = quantile(d$x2, 0.75), q75_x3 = quantile(d$x3, 0.75))
}
analyze_block_12 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2), var_x3 = var(d$x3))
}
analyze_block_13 <- function(d) {
  list(skew_x1 = moments::skewness(d$x1), skew_x2 = moments::skewness(d$x2), skew_x3 = moments::skewness(d$x3))
}
analyze_block_14 <- function(d) {
  list(kurt_x1 = moments::kurtosis(d$x1), kurt_x2 = moments::kurtosis(d$x2), kurt_x3 = moments::kurtosis(d$x3))
}
analyze_block_15 <- function(d) {
  list(n_unique_x1 = length(unique(d$x1)), n_unique_x2 = length(unique(d$x2)), n_unique_x3 = length(unique(d$x3)))
}
analyze_block_16 <- function(d) {
  list(range_x1 = max(d$x1) - min(d$x1), range_x2 = max(d$x2) - min(d$x2), range_x3 = max(d$x3) - min(d$x3))
}
analyze_block_17 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 * d$x2), mean_x1_x3 = mean(d$x1 * d$x3), mean_x2_x3 = mean(d$x2 * d$x3))
}
analyze_block_18 <- function(d) {
  list(sum_x1_x2 = sum(d$x1 * d$x2), sum_x1_x3 = sum(d$x1 * d$x3), sum_x2_x3 = sum(d$x2 * d$x3))
}
analyze_block_19 <- function(d) {
  list(cov_x1_x2 = cov(d$x1, d$x2), cov_x1_x3 = cov(d$x1, d$x3), cov_x2_x3 = cov(d$x2, d$x3))
}
analyze_block_20 <- function(d) {
  list(mean_x1_squared = mean(d$x1^2), mean_x2_squared = mean(d$x2^2), mean_x3_squared = mean(d$x3^2))
}
analyze_block_21 <- function(d) {
  list(mean_x1_cubed = mean(d$x1^3), mean_x2_cubed = mean(d$x2^3), mean_x3_cubed = mean(d$x3^3))
}
analyze_block_22 <- function(d) {
  list(mean_x1_log = mean(log(d$x1)), mean_x2_log = mean(log(d$x2)), mean_x3_log = mean(log(d$x3)))
}
analyze_block_23 <- function(d) {
  list(mean_x1_exp = mean(exp(d$x1)), mean_x2_exp = mean(exp(d$x2)), mean_x3_exp = mean(exp(d$x3)))
}
analyze_block_24 <- function(d) {
  list(mean_x1_sqrt = mean(sqrt(d$x1)), mean_x2_sqrt = mean(sqrt(d$x2)), mean_x3_sqrt = mean(sqrt(d$x3)))
}
analyze_block_25 <- function(d) {
  list(mean_x1_abs = mean(abs(d$x1)), mean_x2_abs = mean(abs(d$x2)), mean_x3_abs = mean(abs(d$x3)))
}
analyze_block_26 <- function(d) {
  list(mean_x1_sin = mean(sin(d$x1)), mean_x2_sin = mean(sin(d$x2)), mean_x3_sin = mean(sin(d$x3)))
}
analyze_block_27 <- function(d) {
  list(mean_x1_cos = mean(cos(d$x1)), mean_x2_cos = mean(cos(d$x2)), mean_x3_cos = mean(cos(d$x3)))
}
analyze_block_28 <- function(d) {
  list(mean_x1_tan = mean(tan(d$x1)), mean_x2_tan = mean(tan(d$x2)), mean_x3_tan = mean(tan(d$x3)))
}
analyze_block_29 <- function(d) {
  list(mean_x1_sinh = mean(sinh(d$x1)), mean_x2_sinh = mean(sinh(d$x2)), mean_x3_sinh = mean(sinh(d$x3)))
}
analyze_block_30 <- function(d) {
  list(mean_x1_cosh = mean(cosh(d$x1)), mean_x2_cosh = mean(cosh(d$x2)), mean_x3_cosh = mean(cosh(d$x3)))
}
analyze_block_31 <- function(d) {
  list(mean_x1_tanh = mean(tanh(d$x1)), mean_x2_tanh = mean(tanh(d$x2)), mean_x3_tanh = mean(tanh(d$x3)))
}
analyze_block_32 <- function(d) {
  list(mean_x1_1_over_x = mean(1/d$x1), mean_x2_1_over_x = mean(1/d$x2), mean_x3_1_over_x = mean(1/d$x3))
}
analyze_block_33 <- function(d) {
  list(mean_x1_x_squared = mean(d$x1 * d$x1), mean_x2_x_squared = mean(d$x2 * d$x2), mean_x3_x_squared = mean(d$x3 * d$x3))
}
analyze_block_34 <- function(d) {
  list(mean_x1_x_cubed = mean(d$x1 * d$x1 * d$x1), mean_x2_x_cubed = mean(d$x2 * d$x2 * d$x2), mean_x3_x_cubed = mean(d$x3 * d$x3 * d$x3))
}
analyze_block_35 <- function(d) {
  list(mean_x1_x_log = mean(d$x1 * log(d$x1)), mean_x2_x_log = mean(d$x2 * log(d$x2)), mean_x3_x_log = mean(d$x3 * log(d$x3)))
}
analyze_block_36 <- function(d) {
  list(mean_x1_x_exp = mean(d$x1 * exp(d$x1)), mean_x2_x_exp = mean(d$x2 * exp(d$x2)), mean_x3_x_exp = mean(d$x3 * exp(d$x3)))
}
analyze_block_37 <- function(d) {
  list(mean_x1_x_sqrt = mean(d$x1 * sqrt(d$x1)), mean_x2_x_sqrt = mean(d$x2 * sqrt(d$x2)), mean_x3_x_sqrt = mean(d$x3 * sqrt(d$x3)))
}
analyze_block_38 <- function(d) {
  list(mean_x1_x_abs = mean(d$x1 * abs(d$x1)), mean_x2_x_abs = mean(d$x2 * abs(d$x2)), mean_x3_x_abs = mean(d$x3 * abs(d$x3)))
}
analyze_block_39 <- function(d) {
  list(mean_x1_x_sin = mean(d$x1 * sin(d$x1)), mean_x2_x_sin = mean(d$x2 * sin(d$x2)), mean_x3_x_sin = mean(d$x3 * sin(d$x3)))
}
analyze_block_40 <- function(d) {
  list(mean_x1_x_cos = mean(d$x1 * cos(d$x1)), mean_x2_x_cos = mean(d$x2 * cos(d$x2)), mean_x3_x_cos = mean(d$x3 * cos(d$x3)))
}
analyze_block_41 <- function(d) {
  list(mean_x1_x_tan = mean(d$x1 * tan(d$x1)), mean_x2_x_tan = mean(d$x2 * tan(d$x2)), mean_x3_x_tan = mean(d$x3 * tan(d$x3)))
}
analyze_block_42 <- function(d) {
  list(mean_x1_x_sinh = mean(d$x1 * sinh(d$x1)), mean_x2_x_sinh = mean(d$x2 * sinh(d$x2)), mean_x3_x_sinh = mean(d$x3 * sinh(d$x3)))
}
analyze_block_43 <- function(d) {
  list(mean_x1_x_cosh = mean(d$x1 * cosh(d$x1)), mean_x2_x_cosh = mean(d$x2 * cosh(d$x2)), mean_x3_x_cosh = mean(d$x3 * cosh(d$x3)))
}
analyze_block_44 <- function(d) {
  list(mean_x1_x_tanh = mean(d$x1 * tanh(d$x1)), mean_x2_x_tanh = mean(d$x2 * tanh(d$x2)), mean_x3_x_tanh = mean(d$x3 * tanh(d$x3)))
}
analyze_block_45 <- function(d) {
  list(mean_x1_x_1_over_x = mean(d$x1 * 1/d$x1), mean_x2_x_1_over_x = mean(d$x2 * 1/d$x2), mean_x3_x_1_over_x = mean(d$x3 * 1/d$x3))
}
analyze_block_46 <- function(d) {
  list(mean_x1_x_squared_x = mean(d$x1 * d$x1 * d$x1), mean_x2_x_squared_x = mean(d$x2 * d$x2 * d$x2), mean_x3_x_squared_x = mean(d$x3 * d$x3 * d$x3))
}
analyze_block_47 <- function(d) {
  list(mean_x1_x_squared_x_squared = mean(d$x1 * d$x1 * d$x1 * d$x1), mean_x2_x_squared_x_squared = mean(d$x2 * d$x2 * d$x2 * d$x2), mean_x3_x_squared_x_squared = mean(d$x3 * d$x3 * d$x3 * d$x3))
}
analyze_block_48 <- function(d) {
  list(mean_x1_x_squared_x_cubed = mean(d$x1 * d$x1 * d$x1 * d$x1 * d$x1), mean_x2_x_squared_x_cubed = mean(d$x2 * d$x2 * d$x2 * d$x2 * d$x2), mean_x3_x_squared_x_cubed = mean(d$x3 * d$x3 * d$x3 * d$x3 * d$x3))
}
analyze_block_49 <- function(d) {
  list(mean_x1_x_squared_x_squared_x = mean(d$x1 * d$x1 * d$x1 * d$x1 * d$x1 * d$x1), mean_x2_x_squared_x_squared_x = mean(d$x2 * d$x2 * d$x2 * d$x2 * d$x2 * d$x2), mean_x3_x_squared_x_squared_x = mean(d$x3 * d$x3 * d$x3 * d$x3 * d$x3 * d$x3))
}
analyze_block_50 <- function(d) {
  list(mean_x1_x_squared_x_squared_x_squared = mean(d$x1 * d$x1 * d$x1 * d$x1 * d$x1 * d$x1 * d$x1), mean_x2_x_squared_x_squared_x_squared = mean(d$x2 * d$x2 * d$x2 * d$x2 * d$x2 * d$x2 * d$x2), mean_x3_x_squared_x_squared_x_squared = mean(d$x3 * d$x3 * d$x3 * d$x3 * d$x3 * d$x3 * d$x3))
}

# ---- functions with changes ----
analyze_block_51 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2, data = d)
  list(coef_x2 = coef(model)[2], r_squared = summary(model)$r.squared)
}
analyze_block_52 <- function(d) {
  # Include x2 and x3 in the model
  model <- lm(d$x1 ~ d$x2 + d$x3, data = d)
  list(coef_x2 = coef(model)[2], coef_x3 = coef(model)[3], r_squared = summary(model)$r.squared)
}
analyze_block_53 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x2 ~ d$x1, data = d)
  list(coef_x1 = coef(model)[2], r_squared = summary(model)$r.squared)
}
analyze_block_54 <- function(d) {
  # Include x1 and x3 in the model
  model <- lm(d$x2 ~ d$x1 + d$x3, data = d)
  list(coef_x1 = coef(model)[2], coef_x3 = coef(model)[3], r_squared = summary(model)$r.squared)
}
analyze_block_55 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1, data = d)
  list(coef_x1 = coef(model)[2], r_squared = summary(model)$r.squared)
}
analyze_block_56 <- function(d) {
  # Include x1 and x2 in the model
  model <- lm(d$x3 ~ d$x1 + d$x2, data = d)
  list(coef_x1 = coef(model)[2], coef_x2 = coef(model)[3], r_squared = summary(model)$r.squared)
}
analyze_block_57 <- function(d) {
  # Standardized coefficients
  model <- lm(d$x1 ~ d$x2 + d$x3, data = d)
  list(std_coef_x2 = coef(model)[2], std_coef_x3 = coef(model)[3], r_squared = summary(model)$r.squared)
}
analyze_block_58 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], r_squared = summary(model)$r.squared)
}
analyze_block_59 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], r_squared = summary(model)$r.squared)
}
analyze_block_60 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], r_squared = summary(model)$r.squared)
}
analyze_block_61 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], r_squared = summary(model)$r.squared)
}
analyze_block_62 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], r_squared = summary(model)$r.squared)
}
analyze_block_63 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], r_squared = summary(model)$r.squared)
}
analyze_block_64 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3) + I(d$x2^4), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], coef_x2_fourth = coef(model)[5], r_squared = summary(model)$r.squared)
}
analyze_block_65 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], r_squared = summary(model)$r.squared)
}
analyze_block_66 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], r_squared = summary(model)$r.squared)
}
analyze_block_67 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3) + I(d$x2^4) + I(d$x2^5), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], coef_x2_fourth = coef(model)[5], coef_x2_fifth = coef(model)[6], r_squared = summary(model)$r.squared)
}
analyze_block_68 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], r_squared = summary(model)$r.squared)
}
analyze_block_69 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], r_squared = summary(model)$r.squared)
}
analyze_block_70 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3) + I(d$x2^4) + I(d$x2^5) + I(d$x2^6), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], coef_x2_fourth = coef(model)[5], coef_x2_fifth = coef(model)[6], coef_x2_sixth = coef(model)[7], r_squared = summary(model)$r.squared)
}
analyze_block_71 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], r_squared = summary(model)$r.squared)
}
analyze_block_72 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], r_squared = summary(model)$r.squared)
}
analyze_block_73 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3) + I(d$x2^4) + I(d$x2^5) + I(d$x2^6) + I(d$x2^7), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], coef_x2_fourth = coef(model)[5], coef_x2_fifth = coef(model)[6], coef_x2_sixth = coef(model)[7], coef_x2_seventh = coef(model)[8], r_squared = summary(model)$r.squared)
}
analyze_block_74 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], r_squared = summary(model)$r.squared)
}
analyze_block_75 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], r_squared = summary(model)$r.squared)
}
analyze_block_76 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3) + I(d$x2^4) + I(d$x2^5) + I(d$x2^6) + I(d$x2^7) + I(d$x2^8), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], coef_x2_fourth = coef(model)[5], coef_x2_fifth = coef(model)[6], coef_x2_sixth = coef(model)[7], coef_x2_seventh = coef(model)[8], coef_x2_eighth = coef(model)[9], r_squared = summary(model)$r.squared)
}
analyze_block_77 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7) + I(d$x1^8), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], coef_x1_eighth = coef(model)[9], r_squared = summary(model)$r.squared)
}
analyze_block_78 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7) + I(d$x1^8), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], coef_x1_eighth = coef(model)[9], r_squared = summary(model)$r.squared)
}
analyze_block_79 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3) + I(d$x2^4) + I(d$x2^5) + I(d$x2^6) + I(d$x2^7) + I(d$x2^8) + I(d$x2^9), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], coef_x2_fourth = coef(model)[5], coef_x2_fifth = coef(model)[6], coef_x2_sixth = coef(model)[7], coef_x2_seventh = coef(model)[8], coef_x2_eighth = coef(model)[9], coef_x2_ninth = coef(model)[10], r_squared = summary(model)$r.squared)
}
analyze_block_80 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7) + I(d$x1^8) + I(d$x1^9), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], coef_x1_eighth = coef(model)[9], coef_x1_ninth = coef(model)[10], r_squared = summary(model)$r.squared)
}
analyze_block_81 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7) + I(d$x1^8) + I(d$x1^9), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], coef_x1_eighth = coef(model)[9], coef_x1_ninth = coef(model)[10], r_squared = summary(model)$r.squared)
}
analyze_block_82 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3) + I(d$x2^4) + I(d$x2^5) + I(d$x2^6) + I(d$x2^7) + I(d$x2^8) + I(d$x2^9) + I(d$x2^10), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], coef_x2_fourth = coef(model)[5], coef_x2_fifth = coef(model)[6], coef_x2_sixth = coef(model)[7], coef_x2_seventh = coef(model)[8], coef_x2_eighth = coef(model)[9], coef_x2_ninth = coef(model)[10], coef_x2_tenth = coef(model)[11], r_squared = summary(model)$r.squared)
}
analyze_block_83 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7) + I(d$x1^8) + I(d$x1^9) + I(d$x1^10), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], coef_x1_eighth = coef(model)[9], coef_x1_ninth = coef(model)[10], coef_x1_tenth = coef(model)[11], r_squared = summary(model)$r.squared)
}
analyze_block_84 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7) + I(d$x1^8) + I(d$x1^9) + I(d$x1^10), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], coef_x1_eighth = coef(model)[9], coef_x1_ninth = coef(model)[10], coef_x1_tenth = coef(model)[11], r_squared = summary(model)$r.squared)
}
analyze_block_85 <- function(d) {
  # Include x2 in the model
  model <- lm(d$x1 ~ d$x2 + I(d$x2^2) + I(d$x2^3) + I(d$x2^4) + I(d$x2^5) + I(d$x2^6) + I(d$x2^7) + I(d$x2^8) + I(d$x2^9) + I(d$x2^10) + I(d$x2^11), data = d)
  list(coef_x2 = coef(model)[2], coef_x2_squared = coef(model)[3], coef_x2_cubed = coef(model)[4], coef_x2_fourth = coef(model)[5], coef_x2_fifth = coef(model)[6], coef_x2_sixth = coef(model)[7], coef_x2_seventh = coef(model)[8], coef_x2_eighth = coef(model)[9], coef_x2_ninth = coef(model)[10], coef_x2_tenth = coef(model)[11], coef_x2_eleventh = coef(model)[12], r_squared = summary(model)$r.squared)
}
analyze_block_86 <- function(d) {
  # Include x1 in the model
  model <- lm(d$x2 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7) + I(d$x1^8) + I(d$x1^9) + I(d$x1^10) + I(d$x1^11), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef_x1_fourth = coef(model)[5], coef_x1_fifth = coef(model)[6], coef_x1_sixth = coef(model)[7], coef_x1_seventh = coef(model)[8], coef_x1_eighth = coef(model)[9], coef_x1_ninth = coef(model)[10], coef_x1_tenth = coef(model)[11], coef_x1_eleventh = coef(model)[12], r_squared = summary(model)$r.squared)
}
analyze_block_87 <- function(d) {
  # Include x3 in the model
  model <- lm(d$x3 ~ d$x1 + I(d$x1^2) + I(d$x1^3) + I(d$x1^4) + I(d$x1^5) + I(d$x1^6) + I(d$x1^7) + I(d$x1^8) + I(d$x1^9) + I(d$x1^10) + I(d$x1^11), data = d)
  list(coef_x1 = coef(model)[2], coef_x1_squared = coef(model)[3], coef_x1_cubed = coef(model)[4], coef
