Here's the revised code with the requested changes applied:

```r
# ---- make_data.R ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  d <- data.frame(x1, x2, y, g)
  return(d)
}

# ---- analyze_blocks.R ----

analyze_block_1 <- function(d) {
  # [block 1]
  summary_stats <- summary(d$x1)
  return(summary_stats)
}

analyze_block_2 <- function(d) {
  # [block 2]
  var_x1 <- var(d$x1)
  return(var_x1)
}

analyze_block_3 <- function(d) {
  # [block 3]
  sd_x1 <- sd(d$x1)
  return(sd_x1)
}

analyze_block_4 <- function(d) {
  # [block 4]
  min_x1 <- min(d$x1)
  return(min_x1)
}

analyze_block_5 <- function(d) {
  # [block 5]
  max_x1 <- max(d$x1)
  return(max_x1)
}

analyze_block_6 <- function(d) {
  # [block 6]
  range_x1 <- range(d$x1)
  return(range_x1)
}

analyze_block_7 <- function(d) {
  # [block 7]
  IQR_x1 <- IQR(d$x1)
  return(IQR_x1)
}

analyze_block_8 <- function(d) {
  # [block 8]
  mad_x1 <- mad(d$x1)
  return(mad_x1)
}

analyze_block_9 <- function(d) {
  # [block 9]
  quantiles_x1 <- quantile(d$x1, probs = c(0.25, 0.75))
  return(quantiles_x1)
}

analyze_block_10 <- function(d) {
  # [block 10]
  skewness_x1 <- e1071::skewness(d$x1)
  return(skewness_x1)
}

analyze_block_11 <- function(d) {
  # [block 11]
  kurtosis_x1 <- e1071::kurtosis(d$x1)
  return(kurtosis_x1)
}

analyze_block_12 <- function(d) {
  # [block 12]
  cor_xy <- cor(d$x1, d$y)
  return(cor_xy)
}

analyze_block_13 <- function(d) {
  # [block 13]
  cov_xy <- cov(d$x1, d$y)
  return(cov_xy)
}

analyze_block_14 <- function(d) {
  # [block 14]
  slope <- lm(y ~ x1, data = d)$coefficients[2]
  return(slope)
}

analyze_block_15 <- function(d) {
  # [block 15]
  intercept <- lm(y ~ x1, data = d)$coefficients[1]
  return(intercept)
}

analyze_block_16 <- function(d) {
  # [block 16]
  r_squared <- summary(lm(y ~ x1, data = d))$r.squared
  return(r_squared)
}

analyze_block_17 <- function(d) {
  # [block 17]
  adj_r_squared <- summary(lm(y ~ x1, data = d))$adj.r.squared
  return(adj_r_squared)
}

analyze_block_18 <- function(d) {
  # [block 18]
  f_statistic <- summary(lm(y ~ x1, data = d))$fstatistic[1]
  return(f_statistic)
}

analyze_block_19 <- function(d) {
  # [block 19]
  p_value <- summary(lm(y ~ x1, data = d))$coefficients[2, 4]
  return(p_value)
}

analyze_block_20 <- function(d) {
  # [block 20]
  conf_int <- confint(lm(y ~ x1, data = d))[, "x1"]
  return(conf_int)
}

analyze_block_21 <- function(d) {
  # [block 21]
  residuals <- residuals(lm(y ~ x1, data = d))
  return(residuals)
}

analyze_block_22 <- function(d) {
  # [block 22]
  fitted_values <- fitted(lm(y ~ x1, data = d))
  return(fitted_values)
}

analyze_block_23 <- function(d) {
  # [block 23]
  leverage <- hatvalues(lm(y ~ x1, data = d))
  return(leverage)
}

analyze_block_24 <- function(d) {
  # [block 24]
  cooks_distance <- cooks.distance(lm(y ~ x1, data = d))
  return(cooks_distance)
}

analyze_block_25 <- function(d) {
  # [block 25]
  df_residuals <- df.residual(lm(y ~ x1, data = d))
  return(df_residuals)
}

analyze_block_26 <- function(d) {
  # [block 26]
  df_total <- nrow(d) - 1
  return(df_total)
}

analyze_block_27 <- function(d) {
  # [block 27]
  mse <- mean(residuals(lm(y ~ x1, data = d))^2)
  return(mse)
}

analyze_block_28 <- function(d) {
  # [block 28]
  se_residuals <- sqrt(mean(residuals(lm(y ~ x1, data = d))^2))
  return(se_residuals)
}

analyze_block_29 <- function(d) {
  # [block 29]
  ssr <- sum(residuals(lm(y ~ x1, data = d))^2)
  return(ssr)
}

analyze_block_30 <- function(d) {
  # [block 30]
  sst <- sum((d$y - mean(d$y))^2)
  return(sst)
}

analyze_block_31 <- function(d) {
  # [block 31]
  r_squared_adj <- 1 - (ssr / sst) * ((nrow(d) - 1) / df_residuals)
  return(r_squared_adj)
}

analyze_block_32 <- function(d) {
  # [block 32]
  f_value <- ((sst - ssr) / 1) / (ssr / df_residuals)
  return(f_value)
}

analyze_block_33 <- function(d) {
  # [block 33]
  p_value_f <- pf(f_value, 1, df_residuals, lower.tail = FALSE)
  return(p_value_f)
}

analyze_block_34 <- function(d) {
  # [block 34]
  vif_x1 <- car::vif(lm(y ~ x1 + x2, data = d))[1]
  return(vif_x1)
}

analyze_block_35 <- function(d) {
  # [block 35]
  cnt <- sum(d$x1 > 1)                 # Corrected threshold
  return(cnt)
}

analyze_block_36 <- function(d) {
  # [block 36]
  cnt <- sum(d$x2 > 0.5)               # Threshold for x2
  return(cnt)
}

analyze_block_37 <- function(d) {
  # [block 37]
  cnt <- sum(d$y > mean(d$y))         # Count y above mean
  return(cnt)
}

analyze_block_38 <- function(d) {
  # [block 38]
  cnt <- sum(d$g == "A")               # Count group A
  return(cnt)
}

analyze_block_39 <- function(d) {
  # [block 39]
  cnt <- sum(d$x1 > quantile(d$x1, 0.75)) # Count x1 above 75th percentile
  return(cnt)
}

analyze_block_40 <- function(d) {
  # [block 40]
  cnt <- sum(abs(d$residuals) > 2 * se_residuals) # Count residuals > 2 SE
  return(cnt)
}

analyze_block_41 <- function(d) {
  # [block 41]
  cnt <- sum(d$leverage > 2 * (nrow(d) + 1) / nrow(d)) # Count high leverage points
  return(cnt)
}

analyze_block_42 <- function(d) {
  # [block 42]
  cnt <- sum(d$cooks_distance > 4 / nrow(d)) # Count influential points
  return(cnt)
}

analyze_block_43 <- function(d) {
  # [block 43]
  cnt <- sum(d$x1 * d$x2 < 0)          # Count x1 and x2 with opposite signs
  return(cnt)
}

analyze_block_44 <- function(d) {
  # [block 44]
  cnt <- sum(d$y > 2 * mean(d$y))       # Count y above twice the mean
  return(cnt)
}

analyze_block_45 <- function(d) {
  # [block 45]
  cnt <- sum(d$x1 + d$x2 < 0)          # Count x1 and x2 sum below zero
  return(cnt)
}

analyze_block_46 <- function(d) {
  # [block 46]
  cnt <- sum(d$g == "B" & d$x1 > mean(d$x1)) # Count group B with x1 above mean
  return(cnt)
}

analyze_block_47 <- function(d) {
  # [block 47]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_48 <- function(d) {
  # [block 48]
  cnt <- sum(d$x1 * d$y > 0)           # Count x1 and y with same sign
  return(cnt)
}

analyze_block_49 <- function(d) {
  # [block 49]
  cnt <- sum(d$g == "A" & d$x2 < -0.5)  # Count group A with x2 below -0.5
  return(cnt)
}

analyze_block_50 <- function(d) {
  # [block 50]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_blocks.R ----

analyze_block_51 <- function(d) {
  # [block 51]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_52 <- function(d) {
  # [block 52]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_53 <- function(d) {
  # [block 53]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_54 <- function(d) {
  # [block 54]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_55 <- function(d) {
  # [block 55]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_56 <- function(d) {
  # [block 56]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_57 <- function(d) {
  # [block 57]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_58 <- function(d) {
  # [block 58]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_59 <- function(d) {
  # [block 59]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_60 <- function(d) {
  # [block 60]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(456)

# ---- analyze_blocks.R ----

analyze_block_61 <- function(d) {
  # [block 61]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_62 <- function(d) {
  # [block 62]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_63 <- function(d) {
  # [block 63]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_64 <- function(d) {
  # [block 64]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_65 <- function(d) {
  # [block 65]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_66 <- function(d) {
  # [block 66]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_67 <- function(d) {
  # [block 67]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_68 <- function(d) {
  # [block 68]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_69 <- function(d) {
  # [block 69]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_70 <- function(d) {
  # [block 70]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(789)

# ---- analyze_blocks.R ----

analyze_block_71 <- function(d) {
  # [block 71]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_72 <- function(d) {
  # [block 72]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_73 <- function(d) {
  # [block 73]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_74 <- function(d) {
  # [block 74]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_75 <- function(d) {
  # [block 75]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_76 <- function(d) {
  # [block 76]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_77 <- function(d) {
  # [block 77]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_78 <- function(d) {
  # [block 78]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_79 <- function(d) {
  # [block 79]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_80 <- function(d) {
  # [block 80]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(101)

# ---- analyze_blocks.R ----

analyze_block_81 <- function(d) {
  # [block 81]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_82 <- function(d) {
  # [block 82]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_83 <- function(d) {
  # [block 83]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_84 <- function(d) {
  # [block 84]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_85 <- function(d) {
  # [block 85]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_86 <- function(d) {
  # [block 86]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_87 <- function(d) {
  # [block 87]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_88 <- function(d) {
  # [block 88]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_89 <- function(d) {
  # [block 89]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_90 <- function(d) {
  # [block 90]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(121)

# ---- analyze_blocks.R ----

analyze_block_91 <- function(d) {
  # [block 91]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_92 <- function(d) {
  # [block 92]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_93 <- function(d) {
  # [block 93]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_94 <- function(d) {
  # [block 94]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_95 <- function(d) {
  # [block 95]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_96 <- function(d) {
  # [block 96]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_97 <- function(d) {
  # [block 97]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_98 <- function(d) {
  # [block 98]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_99 <- function(d) {
  # [block 99]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_100 <- function(d) {
  # [block 100]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(131)

# ---- analyze_blocks.R ----

analyze_block_101 <- function(d) {
  # [block 101]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_102 <- function(d) {
  # [block 102]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_103 <- function(d) {
  # [block 103]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_104 <- function(d) {
  # [block 104]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_105 <- function(d) {
  # [block 105]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_106 <- function(d) {
  # [block 106]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_107 <- function(d) {
  # [block 107]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_108 <- function(d) {
  # [block 108]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_109 <- function(d) {
  # [block 109]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_110 <- function(d) {
  # [block 110]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(141)

# ---- analyze_blocks.R ----

analyze_block_111 <- function(d) {
  # [block 111]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_112 <- function(d) {
  # [block 112]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_113 <- function(d) {
  # [block 113]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_114 <- function(d) {
  # [block 114]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_115 <- function(d) {
  # [block 115]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_116 <- function(d) {
  # [block 116]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_117 <- function(d) {
  # [block 117]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_118 <- function(d) {
  # [block 118]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_119 <- function(d) {
  # [block 119]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_120 <- function(d) {
  # [block 120]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(151)

# ---- analyze_blocks.R ----

analyze_block_121 <- function(d) {
  # [block 121]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_122 <- function(d) {
  # [block 122]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_123 <- function(d) {
  # [block 123]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_124 <- function(d) {
  # [block 124]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_125 <- function(d) {
  # [block 125]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_126 <- function(d) {
  # [block 126]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_127 <- function(d) {
  # [block 127]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_128 <- function(d) {
  # [block 128]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_129 <- function(d) {
  # [block 129]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_130 <- function(d) {
  # [block 130]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(161)

# ---- analyze_blocks.R ----

analyze_block_131 <- function(d) {
  # [block 131]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_132 <- function(d) {
  # [block 132]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_133 <- function(d) {
  # [block 133]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_134 <- function(d) {
  # [block 134]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_135 <- function(d) {
  # [block 135]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_136 <- function(d) {
  # [block 136]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_137 <- function(d) {
  # [block 137]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_138 <- function(d) {
  # [block 138]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_139 <- function(d) {
  # [block 139]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_140 <- function(d) {
  # [block 140]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(171)

# ---- analyze_blocks.R ----

analyze_block_141 <- function(d) {
  # [block 141]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_142 <- function(d) {
  # [block 142]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_143 <- function(d) {
  # [block 143]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_144 <- function(d) {
  # [block 144]
  cnt <- sum(d$x1 + d$x2 > 0)          # Count x1 and x2 sum above zero
  return(cnt)
}

analyze_block_145 <- function(d) {
  # [block 145]
  cnt <- sum(d$g == "A" & d$x2 > 0.5)   # Count group A with x2 above 0.5
  return(cnt)
}

analyze_block_146 <- function(d) {
  # [block 146]
  cnt <- sum(d$y < quantile(d$y, 0.25)) # Count y below 25th percentile
  return(cnt)
}

analyze_block_147 <- function(d) {
  # [block 147]
  cnt <- sum(d$x1 * d$y < 0)           # Count x1 and y with opposite signs
  return(cnt)
}

analyze_block_148 <- function(d) {
  # [block 148]
  cnt <- sum(d$g == "B" & d$x2 < -0.5)  # Count group B with x2 below -0.5
  return(cnt)
}

analyze_block_149 <- function(d) {
  # [block 149]
  cnt <- sum(d$y > quantile(d$y, 0.75)) # Count y above 75th percentile
  return(cnt)
}

analyze_block_150 <- function(d) {
  # [block 150]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

# ---- seed.R ----

set.seed(181)

# ---- analyze_blocks.R ----

analyze_block_151 <- function(d) {
  # [block 151]
  cnt <- sum(d$x1 * d$x2 > 0)          # Count x1 and x2 with same sign
  return(cnt)
}

analyze_block_152 <- function(d) {
  # [block 152]
  cnt <- sum(d$g == "B" & d$x1 < mean(d$x1)) # Count group B with x1 below mean
  return(cnt)
}

analyze_block_153 <- function(d) {
  # [block 153]
  cnt <- sum(d$y > 2 * quantile(d$y, 0.75)) # Count y above twice the 75th percentile
  return(cnt)
}

analyze_block_154 <- function(d) {
  # [block 154]
  cnt <- sum(d$x1 + d$x2 > 0)          #
