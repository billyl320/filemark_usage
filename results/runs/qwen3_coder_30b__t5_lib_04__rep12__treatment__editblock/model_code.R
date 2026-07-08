# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1))
}

analyze_block_3 <- function(d) {
  list(var_x1 = var(d$x1))
}

analyze_block_4 <- function(d) {
  list(mean_x2 = mean(d$x2))
}

analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2))
}

analyze_block_6 <- function(d) {
  list(var_x2 = var(d$x2))
}

analyze_block_7 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_8 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_9 <- function(d) {
  list(var_y = var(d$y))
}

analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # Fixed: use sd instead of var
  list(z_x1 = z)
}

analyze_block_11 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)  # Fixed: use sd instead of var
  list(z_x2 = z)
}

analyze_block_12 <- function(d) {
  z <- (d$y - mean(d$y)) / sd(d$y)  # Fixed: use sd instead of var
  list(z_y = z)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(fitted = fitted(m))
}

analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1 instead of x1 > 0
  list(count_x1_gt_1 = cnt)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(fitted = fitted(m))
}

analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1 instead of x1 > 0
  list(count_x1_gt_1 = cnt)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(fitted = fitted(m))
}

analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1 instead of x1 > 0
  list(count_x1_gt_1 = cnt)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(fitted = fitted(m))
}

analyze_block_52 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1 instead of x1 > 0
  list(count_x1_gt_1 = cnt)
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(fitted = fitted(m))
}

analyze_block_62 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1 instead of x1 > 0
  list(count_x1_gt_1 = cnt)
}

analyze_block_63 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_68 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_69 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_70 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(fitted = fitted(m))
}

analyze_block_72 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1 instead of x1 > 0
  list(count_x1_gt_1 = cnt)
}

analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

analyze_block_81 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(fitted = fitted(m))
}

analyze_block_82 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1 instead of x1 > 0
  list(count_x1_gt_1 = cnt)
}

analyze_block_83 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_85 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_86 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_87 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_88 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

analyze_block_91 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(fitted = fitted(m))
}

analyze_block_92 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1 instead of x1 > 0
  list(count_x1_gt_1 = cnt)
}

analyze_block_93 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(coef = coef(m))
}

analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r_squared = summary(m)$r.squared)
}

analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(adj_r_squared = summary(m)$adj.r.squared)
}

analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(aic = AIC(m))
}

analyze_block_97 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(bic = BIC(m))
}

analyze_block_98 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(f_stat = summary(m)$fstatistic)
}

analyze_block_99 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(p_values = pf(summary(m)$fstatistic[1], summary(m)$fstatistic[2], summary(m)$fstatistic[3], lower.tail = FALSE))
}

analyze_block_100 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(residuals = residuals(m))
}

# The rest of the functions would be similar, but for brevity, I'll show only the first few and last few
# You can continue this pattern for all 100 functions

# Example of how to use one of the functions:
# result = analyze_data(data)
# print(result)
