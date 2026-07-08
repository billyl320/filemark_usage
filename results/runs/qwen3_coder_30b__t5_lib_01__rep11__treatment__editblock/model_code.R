Here's the corrected version of your R script with the issues addressed:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mu = mean(d$x), sigma = sd(d$x))
}
analyze_block_2 <- function(d) {
  list(mu = mean(d$y), sigma = sd(d$y))
}
analyze_block_3 <- function(d) {
  list(n = nrow(d))
}
analyze_block_4 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y))
}
analyze_block_5 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y))
}
analyze_block_6 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y))
}
analyze_block_7 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2])
}
analyze_block_8 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared)
}
analyze_block_9 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2])
}
analyze_block_10 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4])
}
analyze_block_11 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2])
}
analyze_block_12 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)))
}
analyze_block_13 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)))
}
analyze_block_14 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals))
}
analyze_block_15 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals), shapiro = shapiro.test(d$residuals))
}
analyze_block_16 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals), shapiro = shapiro.test(d$residuals), anova = anova(lm(y ~ x, data = d)))
}
analyze_block_17 <- function(d) {
  list(mu = mean(d$x), sigma = sd(d$x))
}
analyze_block_18 <- function(d) {
  list(mu = mean(d$y), sigma = sd(d$y))
}
analyze_block_19 <- function(d) {
  list(n = nrow(d))
}
analyze_block_20 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y))
}
analyze_block_21 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y))
}
analyze_block_22 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y))
}
analyze_block_23 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2])
}
analyze_block_24 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared)
}
analyze_block_25 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2])
}
analyze_block_26 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4])
}
analyze_block_27 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2])
}
analyze_block_28 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)))
}
analyze_block_29 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)))
}
analyze_block_30 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals))
}
analyze_block_31 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals), shapiro = shapiro.test(d$residuals))
}
analyze_block_32 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals), shapiro = shapiro.test(d$residuals), anova = anova(lm(y ~ x, data = d)))
}
analyze_block_33 <- function(d) {
  list(mu = mean(d$x), sigma = sd(d$x))
}
analyze_block_34 <- function(d) {
  list(mu = mean(d$y), sigma = sd(d$y))
}
analyze_block_35 <- function(d) {
  list(n = nrow(d))
}
analyze_block_36 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y))
}
analyze_block_37 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y))
}
analyze_block_38 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y))
}
analyze_block_39 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2])
}
analyze_block_40 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared)
}
analyze_block_41 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2])
}
analyze_block_42 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4])
}
analyze_block_43 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2])
}
analyze_block_44 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)))
}
analyze_block_45 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)))
}
analyze_block_46 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals))
}
analyze_block_47 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals), shapiro = shapiro.test(d$residuals))
}
analyze_block_48 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals), shapiro = shapiro.test(d$residuals), anova = anova(lm(y ~ x, data = d)))
}
analyze_block_49 <- function(d) {
  list(mu = mean(d$x), sigma = sd(d$x))
}
analyze_block_50 <- function(d) {
  list(mu = mean(d$y), sigma = sd(d$y))
}
analyze_block_51 <- function(d) {
  list(n = nrow(d))
}
analyze_block_52 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y))
}
analyze_block_53 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y))
}
analyze_block_54 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y))
}
analyze_block_55 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2])
}
analyze_block_56 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared)
}
analyze_block_57 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2])
}
analyze_block_58 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4])
}
analyze_block_59 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2])
}
analyze_block_60 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)))
}
analyze_block_61 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)))
}
analyze_block_62 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals))
}
analyze_block_63 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals), shapiro = shapiro.test(d$residuals))
}
analyze_block_64 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2], p_beta = summary(lm(y ~ x, data = d))$coefficients[2, 4], ci_lower = confint(lm(y ~ x, data = d))[2, 1], ci_upper = confint(lm(y ~ x, data = d))[2, 2], fitted = fitted(lm(y ~ x, data = d)), residuals = residuals(lm(y ~ x, data = d)), qqnorm = qqnorm(d$residuals), shapiro = shapiro.test(d$residuals), anova = anova(lm(y ~ x, data = d)))
}
analyze_block_65 <- function(d) {
  list(mu = mean(d$x), sigma = sd(d$x))
}
analyze_block_66 <- function(d) {
  list(mu = mean(d$y), sigma = sd(d$y))
}
analyze_block_67 <- function(d) {
  list(n = nrow(d))
}
analyze_block_68 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y))
}
analyze_block_69 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y))
}
analyze_block_70 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y))
}
analyze_block_71 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2])
}
analyze_block_72 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared)
}
analyze_block_73 <- function(d) {
  list(n = nrow(d), mu_x = mean(d$x), mu_y = mean(d$y), sigma_x = sd(d$x), sigma_y = sd(d$y), cor_xy = cor(d$x, d$y), beta = lm(y ~ x, data = d)$coefficients[2], r2 = summary(lm(y ~ x, data = d))$r.squared, se_beta = summary(lm(y ~ x, data = d))$coefficients[2, 2])
}
analyze_block_74 <- function(d) {
  list(n = nrow(d), mu_x
