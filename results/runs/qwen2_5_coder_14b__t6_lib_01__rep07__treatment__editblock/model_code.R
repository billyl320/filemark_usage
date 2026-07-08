# ---- seed.R ----

set.seed(42)

make_data <- function() {
  n <- sample(10:100, 1)
  x1 <- rnorm(n)
  x2 <- runif(n)
  y <- x1 + 2 * x2 + rnorm(n)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analyze blocks ----

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
  list(min_x1 = min(d$x1), max_x1 = max(d$x1))
}

analyze_block_5 <- function(d) {
  list(min_x2 = min(d$x2), max_x2 = max(d$x2))
}

analyze_block_6 <- function(d) {
  list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_7 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_8 <- function(d) {
  list(cor_x2y = cor(d$x2, d$y))
}

analyze_block_9 <- function(d) {
  list(mean_gA = mean(d$y[d$g == "A"]), sd_gA = sd(d$y[d$g == "A"]))
}

analyze_block_10 <- function(d) {
  list(mean_gB = mean(d$y[d$g == "B"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_11 <- function(d) {
  list(t_test = t.test(y ~ g, data = d)$p.value)
}

analyze_block_12 <- function(d) {
  list(lm_coeff = coef(lm(y ~ x1 + x2, data = d)))
}

analyze_block_13 <- function(d) {
  list(r_squared = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}

analyze_block_14 <- function(d) {
  list(adj_r_squared = summary(lm(y ~ x1 + x2, data = d))$adj.r.squared)
}

analyze_block_15 <- function(d) {
  list(f_statistic = summary(lm(y ~ x1 + x2, data = d))$fstatistic[1])
}

analyze_block_16 <- function(d) {
  list(p_value_f = anova(lm(y ~ x1 + x2, data = d))$"Pr(>F)"[1])
}

analyze_block_17 <- function(d) {
  list(residuals_var = var(residuals(lm(y ~ x1 + x2, data = d))))
}

analyze_block_18 <- function(d) {
  list(leverage_max = max(cooks.distance(lm(y ~ x1 + x2, data = d))))
}

analyze_block_19 <- function(d) {
  list(influence_measure = influence.measures(lm(y ~ x1 + x2, data = d))$hat)
}

analyze_block_20 <- function(d) {
  list(x1_outliers = boxplot.stats(d$x1)$out)
}

analyze_block_21 <- function(d) {
  list(x2_outliers = boxplot.stats(d$x2)$out)
}

analyze_block_22 <- function(d) {
  list(y_outliers = boxplot.stats(d$y)$out)
}

analyze_block_23 <- function(d) {
  list(qq_plot = qqnorm(d$y))
}

analyze_block_24 <- function(d) {
  list(shapiro_test = shapiro.test(d$y)$p.value)
}

analyze_block_25 <- function(d) {
  list(kurtosis = kurtosis(d$y))
}

analyze_block_26 <- function(d) {
  list(skewness = skewness(d$y))
}

analyze_block_27 <- function(d) {
  list(acf_plot = acf(residuals(lm(y ~ x1 + x2, data = d)), plot = FALSE)$acf)
}

analyze_block_28 <- function(d) {
  list(pacf_plot = pacf(residuals(lm(y ~ x1 + x2, data = d)), plot = FALSE)$acf)
}

analyze_block_29 <- function(d) {
  list(vif_values = vif(lm(y ~ x1 + x2, data = d)))
}

analyze_block_30 <- function(d) {
  list(corr_matrix = cor(d[, c("x1", "x2")]))
}

analyze_block_31 <- function(d) {
  list(pairwise_t_tests = pairwise.t.test(d$y, d$g)$p.value)
}

analyze_block_32 <- function(d) {
  list(anova_table = anova(lm(y ~ x1 + x2, data = d)))
}

analyze_block_33 <- function(d) {
  list(coef_summary = summary(lm(y ~ x1 + x2, data = d))$coefficients)
}

analyze_block_34 <- function(d) {
  list(residuals_plot = plot(residuals(lm(y ~ x1 + x2, data = d)), main = "Residuals Plot"))
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_36 <- function(d) {
  list(mean_gA = mean(d$y[d$g == "A"]), sd_gA = sd(d$y[d$g == "A"]))
}

analyze_block_37 <- function(d) {
  list(mean_gB = mean(d$y[d$g == "B"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_38 <- function(d) {
  list(t_test = t.test(y ~ g, data = d)$p.value)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  list(lm_coeff = coef(m))
}

analyze_block_40 <- function(d) {
  list(r_squared = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}

analyze_block_41 <- function(d) {
  list(adj_r_squared = summary(lm(y ~ x1 + x2, data = d))$adj.r.squared)
}

analyze_block_42 <- function(d) {
  list(f_statistic = summary(lm(y ~ x1 + x2, data = d))$fstatistic[1])
}

analyze_block_43 <- function(d) {
  list(p_value_f = anova(lm(y ~ x1 + x2, data = d))$"Pr(>F)"[1])
}

analyze_block_44 <- function(d) {
  list(residuals_var = var(residuals(lm(y ~ x1 + x2, data = d))))
}

analyze_block_45 <- function(d) {
  list(leverage_max = max(cooks.distance(lm(y ~ x1 + x2, data = d))))
}

analyze_block_46 <- function(d) {
  list(influence_measure = influence.measures(lm(y ~ x1 + x2, data = d))$hat)
}

analyze_block_47 <- function(d) {
  list(x1_outliers = boxplot.stats(d$x1)$out)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 48]
  list(group_means = gm)
}

analyze_block_49 <- function(d) {
  list(x2_outliers = boxplot.stats(d$x2)$out)
}

analyze_block_50 <- function(d) {
  list(y_outliers = boxplot.stats(d$y)$out)
}

analyze_block_51 <- function(d) {
  list(qq_plot = qqnorm(d$y))
}

analyze_block_52 <- function(d) {
  list(shapiro_test = shapiro.test(d$y)$p.value)
}

analyze_block_53 <- function(d) {
  list(kurtosis = kurtosis(d$y))
}

analyze_block_54 <- function(d) {
  list(skewness = skewness(d$y))
}

analyze_block_55 <- function(d) {
  list(acf_plot = acf(residuals(lm(y ~ x1 + x2, data = d)), plot = FALSE)$acf)
}

analyze_block_56 <- function(d) {
  list(pacf_plot = pacf(residuals(lm(y ~ x1 + x2, data = d)), plot = FALSE)$acf)
}

analyze_block_57 <- function(d) {
  list(vif_values = vif(lm(y ~ x1 + x2, data = d)))
}

analyze_block_58 <- function(d) {
  list(corr_matrix = cor(d[, c("x1", "x2")]))
}

analyze_block_59 <- function(d) {
  list(pairwise_t_tests = pairwise.t.test(d$y, d$g)$p.value)
}

analyze_block_60 <- function(d) {
  list(anova_table = anova(lm(y ~ x1 + x2, data = d)))
}

analyze_block_61 <- function(d) {
  list(coef_summary = summary(lm(y ~ x1 + x2, data = d))$coefficients)
}

analyze_block_62 <- function(d) {
  list(residuals_plot = plot(residuals(lm(y ~ x1 + x2, data = d)), main = "Residuals Plot"))
}

analyze_block_63 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 63]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_64 <- function(d) {
  list(mean_gA = mean(d$y[d$g == "A"]), sd_gA = sd(d$y[d$g == "A"]))
}

analyze_block_65 <- function(d) {
  list(mean_gB = mean(d$y[d$g == "B"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_66 <- function(d) {
  list(t_test = t.test(y ~ g, data = d)$p.value)
}

analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 67]
  list(lm_coeff = coef(m))
}

analyze_block_68 <- function(d) {
  list(r_squared = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}

analyze_block_69 <- function(d) {
  list(adj_r_squared = summary(lm(y ~ x1 + x2, data = d))$adj.r.squared)
}

analyze_block_70 <- function(d) {
  list(f_statistic = summary(lm(y ~ x1 + x2, data = d))$fstatistic[1])
}

analyze_block_71 <- function(d) {
  list(p_value_f = anova(lm(y ~ x1 + x2, data = d))$"Pr(>F)"[1])
}

analyze_block_72 <- function(d) {
  list(residuals_var = var(residuals(lm(y ~ x1 + x2, data = d))))
}

analyze_block_73 <- function(d) {
  list(leverage_max = max(cooks.distance(lm(y ~ x1 + x2, data = d))))
}

analyze_block_74 <- function(d) {
  list(influence_measure = influence.measures(lm(y ~ x1 + x2, data = d))$hat)
}

analyze_block_75 <- function(d) {
  list(x1_outliers = boxplot.stats(d$x1)$out)
}

analyze_block_76 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 76]
  list(group_means = gm)
}

analyze_block_77 <- function(d) {
  list(x2_outliers = boxplot.stats(d$x2)$out)
}

analyze_block_78 <- function(d) {
  list(y_outliers = boxplot.stats(d$y)$out)
}

analyze_block_79 <- function(d) {
  list(qq_plot = qqnorm(d$y))
}

analyze_block_80 <- function(d) {
  list(shapiro_test = shapiro.test(d$y)$p.value)
}

analyze_block_81 <- function(d) {
  list(kurtosis = kurtosis(d$y))
}

analyze_block_82 <- function(d) {
  list(skewness = skewness(d$y))
}

analyze_block_83 <- function(d) {
  list(acf_plot = acf(residuals(lm(y ~ x1 + x2, data = d)), plot = FALSE)$acf)
}

analyze_block_84 <- function(d) {
  list(pacf_plot = pacf(residuals(lm(y ~ x1 + x2, data = d)), plot = FALSE)$acf)
}

analyze_block_85 <- function(d) {
  list(vif_values = vif(lm(y ~ x1 + x2, data = d)))
}

analyze_block_86 <- function(d) {
  list(corr_matrix = cor(d[, c("x1", "x2")]))
}

analyze_block_87 <- function(d) {
  list(pairwise_t_tests = pairwise.t.test(d$y, d$g)$p.value)
}

analyze_block_88 <- function(d) {
  list(anova_table = anova(lm(y ~ x1 + x2, data = d)))
}

analyze_block_89 <- function(d) {
  list(coef_summary = summary(lm(y ~ x1 + x2, data = d))$coefficients)
}

analyze_block_90 <- function(d) {
  list(residuals_plot = plot(residuals(lm(y ~ x1 + x2, data = d)), main = "Residuals Plot"))
}

analyze_block_91 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 91]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_92 <- function(d) {
  list(mean_gA = mean(d$y[d$g == "A"]), sd_gA = sd(d$y[d$g == "A"]))
}

analyze_block_93 <- function(d) {
  list(mean_gB = mean(d$y[d$g == "B"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_94 <- function(d) {
  list(t_test = t.test(y ~ g, data = d)$p.value)
}

analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 95]
  list(lm_coeff = coef(m))
}

analyze_block_96 <- function(d) {
  list(r_squared = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}

analyze_block_97 <- function(d) {
  list(adj_r_squared = summary(lm(y ~ x1 + x2, data = d))$adj.r.squared)
}

analyze_block_98 <- function(d) {
  list(f_statistic = summary(lm(y ~ x1 + x2, data = d))$fstatistic[1])
}

analyze_block_99 <- function(d) {
  list(p_value_f = anova(lm(y ~ x1 + x2, data = d))$"Pr(>F)"[1])
}

analyze_block_100 <- function(d) {
  list(residuals_var = var(residuals(lm(y ~ x1 + x2, data = d))))
}

# ---- main analysis ----

d <- make_data()

results <- lapply(paste0("analyze_block_", 1:100), get)(list = d)

print(results)
