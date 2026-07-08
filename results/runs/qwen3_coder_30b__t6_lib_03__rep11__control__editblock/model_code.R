# ---- helper ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 100)] <- NA
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_4 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}
analyze_block_5 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}
analyze_block_6 <- function(d) {
  list(cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_7 <- function(d) {
  list(cor_x1x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_8 <- function(d) {
  list(cor_x2x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_9 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y))
}
analyze_block_10 <- function(d) {
  list(cor_x2y = cor(d$x2, d$y))
}
analyze_block_11 <- function(d) {
  list(cor_x3y = cor(d$x3, d$y, use = "complete.obs"))
}
analyze_block_12 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_13 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), mean_y = mean(d$y))
}
analyze_block_14 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_15 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE), sd_y = sd(d$y))
}
analyze_block_16 <- function(d) {
  list(n = nrow(d))
}
analyze_block_17 <- function(d) {
  list(n_na_x3 = sum(is.na(d$x3)))
}
analyze_block_18 <- function(d) {
  list(x1_range = range(d$x1))
}
analyze_block_19 <- function(d) {
  list(x2_range = range(d$x2))
}
analyze_block_20 <- function(d) {
  list(x3_range = range(d$x3, na.rm = TRUE))
}
analyze_block_21 <- function(d) {
  list(y_range = range(d$y))
}
analyze_block_22 <- function(d) {
  list(x1_q1 = quantile(d$x1, 0.25), x1_q3 = quantile(d$x1, 0.75))
}
analyze_block_23 <- function(d) {
  list(x2_q1 = quantile(d$x2, 0.25), x2_q3 = quantile(d$x2, 0.75))
}
analyze_block_24 <- function(d) {
  list(x3_q1 = quantile(d$x3, 0.25, na.rm = TRUE), x3_q3 = quantile(d$x3, 0.75, na.rm = TRUE))
}
analyze_block_25 <- function(d) {
  list(y_q1 = quantile(d$y, 0.25), y_q3 = quantile(d$y, 0.75))
}
analyze_block_26 <- function(d) {
  list(x1_median = median(d$x1), x2_median = median(d$x2))
}
analyze_block_27 <- function(d) {
  list(x3_median = median(d$x3, na.rm = TRUE), y_median = median(d$y))
}
analyze_block_28 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_29 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_30 <- function(d) {
  list(x1_var = var(d$x1), x2_var = var(d$x2))
}
analyze_block_31 <- function(d) {
  list(x3_var = var(d$x3, na.rm = TRUE), y_var = var(d$y))
}
analyze_block_32 <- function(d) {
  list(x1_skew = moments::skewness(d$x1), x2_skew = moments::skewness(d$x2))
}
analyze_block_33 <- function(d) {
  list(x3_skew = moments::skewness(d$x3, na.rm = TRUE), y_skew = moments::skewness(d$y))
}
analyze_block_34 <- function(d) {
  list(x1_kurt = moments::kurtosis(d$x1), x2_kurt = moments::kurtosis(d$x2))
}
analyze_block_35 <- function(d) {
  list(x3_kurt = moments::kurtosis(d$x3, na.rm = TRUE), y_kurt = moments::kurtosis(d$y))
}
analyze_block_36 <- function(d) {
  list(x1_summary = summary(d$x1), x2_summary = summary(d$x2))
}
analyze_block_37 <- function(d) {
  list(x3_summary = summary(d$x3), y_summary = summary(d$y))
}
analyze_block_38 <- function(d) {
  list(x1_hist = hist(d$x1, plot = FALSE)$counts)
}
analyze_block_39 <- function(d) {
  list(x2_hist = hist(d$x2, plot = FALSE)$counts)
}
analyze_block_40 <- function(d) {
  list(x3_hist = hist(d$x3, plot = FALSE)$counts)
}
analyze_block_41 <- function(d) {
  list(y_hist = hist(d$y, plot = FALSE)$counts)
}
analyze_block_42 <- function(d) {
  list(x1_quantile = quantile(d$x1, probs = c(0.1, 0.9)))
}
analyze_block_43 <- function(d) {
  list(x2_quantile = quantile(d$x2, probs = c(0.1, 0.9)))
}
analyze_block_44 <- function(d) {
  list(x3_quantile = quantile(d$x3, probs = c(0.1, 0.9), na.rm = TRUE))
}
analyze_block_45 <- function(d) {
  list(y_quantile = quantile(d$y, probs = c(0.1, 0.9)))
}
analyze_block_46 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_47 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_48 <- function(d) {
  list(x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_49 <- function(d) {
  list(x3_mean = mean(d$x3, na.rm = TRUE), y_mean = mean(d$y))
}
analyze_block_50 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_51 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_52 <- function(d) {
  list(x1_range = range(d$x1), x2_range = range(d$x2))
}
analyze_block_53 <- function(d) {
  list(x3_range = range(d$x3, na.rm = TRUE), y_range = range(d$y))
}
analyze_block_54 <- function(d) {
  list(x1_cor = cor(d$x1, d$y), x2_cor = cor(d$x2, d$y))
}
analyze_block_55 <- function(d) {
  list(x3_cor = cor(d$x3, d$y, use = "complete.obs"))
}
analyze_block_56 <- function(d) {
  list(x1_cor = cor(d$x1, d$x2), x1_cor = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_57 <- function(d) {
  list(x2_cor = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_58 <- function(d) {
  list(x1_cor = cor(d$x1, d$y), x2_cor = cor(d$x2, d$y))
}
analyze_block_59 <- function(d) {
  list(x3_cor = cor(d$x3, d$y, use = "complete.obs"))
}
analyze_block_60 <- function(d) {
  list(x1_cor = cor(d$x1, d$x2), x1_cor = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_61 <- function(d) {
  list(x2_cor = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_62 <- function(d) {
  list(x1_cor = cor(d$x1, d$y), x2_cor = cor(d$x2, d$y))
}
analyze_block_63 <- function(d) {
  list(x3_cor = cor(d$x3, d$y, use = "complete.obs"))
}
analyze_block_64 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  list(mean_z1 = mean(z1), sd_z1 = sd(z1))
}
analyze_block_65 <- function(d) {
  z2 <- d$x2 / sd(d$x2)
  list(mean_z2 = mean(z2), sd_z2 = sd(z2))
}
analyze_block_66 <- function(d) {
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(mean_z3 = mean(z3, na.rm = TRUE), sd_z3 = sd(z3, na.rm = TRUE))
}
analyze_block_67 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z2 <- d$x2 / sd(d$x2)
  list(cor_z1z2 = cor(z1, z2))
}
analyze_block_68 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z1z3 = cor(z1, z3, use = "complete.obs"))
}
analyze_block_69 <- function(d) {
  z2 <- d$x2 / sd(d$x2)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z2z3 = cor(z2, z3, use = "complete.obs"))
}
analyze_block_70 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_71 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_72 <- function(d) {
  list(x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_73 <- function(d) {
  list(x3_mean = mean(d$x3, na.rm = TRUE), y_mean = mean(d$y))
}
analyze_block_74 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z2 <- d$x2 / sd(d$x2)
  list(cor_z1z2 = cor(z1, z2))
}
analyze_block_75 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z1z3 = cor(z1, z3, use = "complete.obs"))
}
analyze_block_76 <- function(d) {
  z2 <- d$x2 / sd(d$x2)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z2z3 = cor(z2, z3, use = "complete.obs"))
}
analyze_block_77 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_78 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_79 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z2 <- d$x2 / sd(d$x2)
  list(cor_z1z2 = cor(z1, z2))
}
analyze_block_80 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z1z3 = cor(z1, z3, use = "complete.obs"))
}
analyze_block_81 <- function(d) {
  z2 <- d$x2 / sd(d$x2)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z2z3 = cor(z2, z3, use = "complete.obs"))
}
analyze_block_82 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_83 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_84 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z2 <- d$x2 / sd(d$x2)
  list(cor_z1z2 = cor(z1, z2))
}
analyze_block_85 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z1z3 = cor(z1, z3, use = "complete.obs"))
}
analyze_block_86 <- function(d) {
  z2 <- d$x2 / sd(d$x2)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z2z3 = cor(z2, z3, use = "complete.obs"))
}
analyze_block_87 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_88 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_89 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z2 <- d$x2 / sd(d$x2)
  list(cor_z1z2 = cor(z1, z2))
}
analyze_block_90 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z1z3 = cor(z1, z3, use = "complete.obs"))
}
analyze_block_91 <- function(d) {
  z2 <- d$x2 / sd(d$x2)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z2z3 = cor(z2, z3, use = "complete.obs"))
}
analyze_block_92 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_93 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_94 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z2 <- d$x2 / sd(d$x2)
  list(cor_z1z2 = cor(z1, z2))
}
analyze_block_95 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z2 <- d$x2 / sd(d$x2)
  list(cor_z1z2 = cor(z1, z2))
}
analyze_block_96 <- function(d) {
  z1 <- d$x1 / sd(d$x1)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z1z3 = cor(z1, z3, use = "complete.obs"))
}
analyze_block_97 <- function(d) {
  z2 <- d$x2 / sd(d$x2)
  z3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z2z3 = cor(z2, z3, use = "complete.obs"))
}
analyze_block_98 <- function(d) {
  list(x1_sd = sd(d$x1), x2_sd = sd(d$x2))
}
analyze_block_99 <- function(d) {
  list(x3_sd = sd(d$x3, na.rm = TRUE), y_sd = sd(d$y))
}
analyze_block_100 <- function(d) {
  list(x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}

# ---- model ----
model_block_1 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_2 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_3 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_4 <- function(d) {
  model <- lm(y ~ x1 * x2 + x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_5 <- function(d) {
  model <- lm(y ~ x1 + x2 * x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_6 <- function(d) {
  model <- lm(y ~ x1 * x2 * x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_7 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_8 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_9 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_10 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_11 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x2:x3 + x1:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_13 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_14 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3 + x1:x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_15 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3 + x1:x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_16 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3 + x1:x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_17 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3 + x1:x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_18 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3 + x1:x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_19 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3 + x1:x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}

model_block_20 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3 + x1:x2:x3, data = d)
  list(coef = coef(model), r2 = summary(model)$r.squared)
}
