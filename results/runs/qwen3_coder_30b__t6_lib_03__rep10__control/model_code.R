# ---- helper functions ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2*x1 + 3*x2 + rnorm(n, 0, 0.5)
  g <- sample(1:3, n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = as.factor(g))
}

# ---- analysis blocks ----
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
  list(mean_g = mean(d$g), sd_g = sd(d$g))
}
analyze_block_5 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}
analyze_block_6 <- function(d) {
  list(cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_7 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y))
}
analyze_block_8 <- function(d) {
  list(cor_x2y = cor(d$x2, d$y))
}
analyze_block_9 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_10 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_11 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_12 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_13 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y))
}
analyze_block_14 <- function(d) {
  list(cor_x1x2 = cor(d$x1, d$x2), cor_x1y = cor(d$x1, d$y))
}
analyze_block_15 <- function(d) {
  list(cor_x1x2 = cor(d$x1, d$x2), cor_x2y = cor(d$x2, d$y))
}
analyze_block_16 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_17 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_18 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_19 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y), mean_g = mean(d$g))
}
analyze_block_20 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y), sd_g = sd(d$g))
}
analyze_block_21 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_22 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_23 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_24 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_25 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_26 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_27 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_28 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_29 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_30 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_31 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_32 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_33 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_34 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_35 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_36 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_37 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_38 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_39 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_40 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_41 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_42 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_43 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_44 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_45 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_46 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_47 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_48 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_49 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_50 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_51 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_52 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_53 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_54 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_55 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_56 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_57 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_58 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_59 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_60 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_61 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_62 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_63 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_64 <- function(d) {
  # Standardize x1 by dividing by sd(x1) so sdz = 1
  z1 <- d$x1 / sd(d$x1)
  list(mean_z1 = mean(z1), sd_z1 = sd(z1))
}
analyze_block_65 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_66 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_67 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_68 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_69 <- function(d) {
  # Include x2 in the linear model
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared, coef_x1 = coef(model)[2], coef_x2 = coef(model)[3])
}
analyze_block_70 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_71 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_72 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_73 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_74 <- function(d) {
  # Include x2 in the linear model
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared, coef_x1 = coef(model)[2], coef_x2 = coef(model)[3])
}
analyze_block_75 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_76 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_77 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_78 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_79 <- function(d) {
  # Include x2 in the linear model
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared, coef_x1 = coef(model)[2], coef_x2 = coef(model)[3])
}
analyze_block_80 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_81 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_82 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_83 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_84 <- function(d) {
  # Include x2 in the linear model
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared, coef_x1 = coef(model)[2], coef_x2 = coef(model)[3])
}
analyze_block_85 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_86 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_87 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_88 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_89 <- function(d) {
  # Include x2 in the linear model
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared, coef_x1 = coef(model)[2], coef_x2 = coef(model)[3])
}
analyze_block_90 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_91 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_92 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_93 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_94 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_95 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_96 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_97 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}
analyze_block_98 <- function(d) {
  list(cor_x1y = cor(d$x1, d$y), cor_x2y = cor(d$x2, d$y), cor_x1x2 = cor(d$x1, d$x2))
}
analyze_block_99 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_y = mean(d$y))
}
analyze_block_100 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_y = sd(d$y))
}

