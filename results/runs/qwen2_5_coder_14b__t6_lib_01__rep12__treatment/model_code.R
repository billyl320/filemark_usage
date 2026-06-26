# ---- seed.R ----

set.seed(42)

make_data <- function() {
  n <- 1000
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n, mean = 5 + 3 * d$x1 + 2 * d$x2, sd = 1)
  )
  return(d)
}

# ---- analyze.R ----

analyze_block_1 <- function(d) {
  # Calculate the mean of x1
  res <- list(mean_x1 = mean(d$x1))
  return(res)
}

analyze_block_2 <- function(d) {
  # Calculate the standard deviation of y
  res <- list(sd_y = sd(d$y))
  return(res)
}

analyze_block_3 <- function(d) {
  # Calculate the correlation between x1 and y
  res <- list(cor_x1_y = cor(d$x1, d$y))
  return(res)
}

analyze_block_4 <- function(d) {
  # Calculate the median of x2
  res <- list(median_x2 = median(d$x2))
  return(res)
}

analyze_block_5 <- function(d) {
  # Calculate the sum of y
  res <- list(sum_y = sum(d$y))
  return(res)
}

analyze_block_6 <- function(d) {
  # Calculate the proportion of x1 > 0
  res <- list(prop_x1_gt_0 = mean(d$x1 > 0))
  return(res)
}

analyze_block_7 <- function(d) {
  # Calculate the range of y
  res <- list(range_y = diff(range(d$y)))
  return(res)
}

analyze_block_8 <- function(d) {
  # Calculate the interquartile range of x1
  res <- list(iqr_x1 = IQR(d$x1))
  return(res)
}

analyze_block_9 <- function(d) {
  # Calculate the variance of x2
  res <- list(var_x2 = var(d$x2))
  return(res)
}

analyze_block_10 <- function(d) {
  # Calculate the skewness of y
  res <- list(skew_y = mean((d$y - mean(d$y))^3) / sd(d$y)^3)
  return(res)
}

analyze_block_11 <- function(d) {
  # Calculate the kurtosis of x1
  res <- list(kurt_x1 = mean((d$x1 - mean(d$x1))^4) / sd(d$x1)^4 - 3)
  return(res)
}

analyze_block_12 <- function(d) {
  # Calculate the coefficient of variation of y
  res <- list(cv_y = sd(d$y) / mean(d$y))
  return(res)
}

analyze_block_13 <- function(d) {
  # Calculate the minimum value of x1
  res <- list(min_x1 = min(d$x1))
  return(res)
}

analyze_block_14 <- function(d) {
  # Calculate the maximum value of y
  res <- list(max_y = max(d$y))
  return(res)
}

analyze_block_15 <- function(d) {
  # Calculate the sum of squares of x2
  res <- list(ss_x2 = sum(d$x2^2))
  return(res)
}

analyze_block_16 <- function(d) {
  # Calculate the product moment correlation between x1 and x2
  res <- list(cor_x1_x2 = cor(d$x1, d$x2))
  return(res)
}

analyze_block_17 <- function(d) {
  # Calculate the geometric mean of y
  res <- list(gmean_y = exp(mean(log(d$y))))
  return(res)
}

analyze_block_18 <- function(d) {
  # Calculate the harmonic mean of x1
  res <- list(hmean_x1 = length(d$x1) / sum(1/d$x1))
  return(res)
}

analyze_block_19 <- function(d) {
  # Calculate the trimmed mean of y (5% trimmed)
  res <- list(tmean_y = mean(sort(d$y)[26:974]))
  return(res)
}

analyze_block_20 <- function(d) {
  # Calculate the Winsorized mean of x1 (5% Winsorized)
  res <- list(wmean_x1 = mean(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95))))
  return(res)
}

analyze_block_21 <- function(d) {
  # Calculate the trimmed variance of y (10% trimmed)
  res <- list(tvar_y = var(sort(d$y)[101:899]))
  return(res)
}

analyze_block_22 <- function(d) {
  # Calculate the Winsorized variance of x1 (10% Winsorized)
  res <- list(wvar_x1 = var(pmin(pmax(d$x1, quantile(d$x1, 0.1)), quantile(d$x1, 0.9))))
  return(res)
}

analyze_block_23 <- function(d) {
  # Calculate the trimmed standard deviation of y (5% trimmed)
  res <- list(tsd_y = sqrt(var(sort(d$y)[26:974])))
  return(res)
}

analyze_block_24 <- function(d) {
  # Calculate the Winsorized standard deviation of x1 (5% Winsorized)
  res <- list(wsd_x1 = sqrt(var(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)))))
  return(res)
}

analyze_block_25 <- function(d) {
  # Calculate the trimmed skewness of y (10% trimmed)
  res <- list(tskew_y = mean((sort(d$y)[101:899] - mean(sort(d$y)[101:899]))^3) / var(sort(d$y)[101:899])^(3/2))
  return(res)
}

analyze_block_26 <- function(d) {
  # Calculate the Winsorized skewness of x1 (10% Winsorized)
  res <- list(wskew_x1 = mean((pmin(pmax(d$x1, quantile(d$x1, 0.1)), quantile(d$x1, 0.9)) - mean(pmin(pmax(d$x1, quantile(d$x1, 0.1)), quantile(d$x1, 0.9))))^3) / var(pmin(pmax(d$x1, quantile(d$x1, 0.1)), quantile(d$x1, 0.9)))^(3/2))
  return(res)
}

analyze_block_27 <- function(d) {
  # Calculate the trimmed kurtosis of y (5% trimmed)
  res <- list(tkurt_y = mean((sort(d$y)[26:974] - mean(sort(d$y)[26:974]))^4) / var(sort(d$y)[26:974])^2 - 3)
  return(res)
}

analyze_block_28 <- function(d) {
  # Calculate the Winsorized kurtosis of x1 (5% Winsorized)
  res <- list(wkurt_x1 = mean((pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)) - mean(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95))))^4) / var(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)))^2 - 3)
  return(res)
}

analyze_block_29 <- function(d) {
  # Calculate the trimmed mean absolute deviation of y (10% trimmed)
  res <- list(tmad_y = mean(abs(sort(d$y)[101:899] - mean(sort(d$y)[101:899])))
  return(res)
}

analyze_block_30 <- function(d) {
  # Calculate the Winsorized mean absolute deviation of x1 (5% Winsorized)
  res <- list(wmad_x1 = mean(abs(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)) - mean(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)))))
  return(res)
}

analyze_block_31 <- function(d) {
  # Calculate the trimmed standard error of y (5% trimmed)
  res <- list(tse_y = sqrt(var(sort(d$y)[26:974])) / sqrt(length(sort(d$y)[26:974])))
  return(res)
}

analyze_block_32 <- function(d) {
  # Calculate the Winsorized standard error of x1 (5% Winsorized)
  res <- list(wse_x1 = sqrt(var(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)))) / sqrt(length(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)))))
  return(res)
}

analyze_block_33 <- function(d) {
  # Calculate the trimmed confidence interval of y (5% trimmed)
  res <- list(tci_y = t.test(sort(d$y)[26:974])$conf.int)
  return(res)
}

analyze_block_34 <- function(d) {
  # Calculate the Winsorized confidence interval of x1 (5% Winsorized)
  res <- list(wci_x1 = t.test(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)))$conf.int)
  return(res)
}

analyze_block_35 <- function(d) {
  # Calculate the trimmed hypothesis test for mean of y (5% trimmed)
  res <- list(thtest_y = t.test(sort(d$y)[26:974], mu = 0))
  return(res)
}

analyze_block_36 <- function(d) {
  # Calculate the Winsorized hypothesis test for mean of x1 (5% Winsorized)
  res <- list(whtest_x1 = t.test(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)), mu = 0))
  return(res)
}

analyze_block_37 <- function(d) {
  # Calculate the trimmed regression of y on x1 (5% trimmed)
  res <- list(trreg_y_x1 = lm(sort(d$y)[26:974] ~ sort(d$x1)[26:974]))
  return(res)
}

analyze_block_38 <- function(d) {
  # Calculate the Winsorized regression of y on x1 (5% Winsorized)
  res <- list(wrreg_y_x1 = lm(pmin(pmax(d$y, quantile(d$y, 0.05)), quantile(d$y, 0.95)) ~ pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95))))
  return(res)
}

analyze_block_39 <- function(d) {
  # Calculate the trimmed ANOVA of y on x1 (5% trimmed)
  res <- list(tranova_y_x1 = aov(sort(d$y)[26:974] ~ sort(d$x1)[26:974]))
  return(res)
}

analyze_block_40 <- function(d) {
  # Calculate the Winsorized ANOVA of y on x1 (5% Winsorized)
  res <- list(wanova_y_x1 = aov(pmin(pmax(d$y, quantile(d$y, 0.05)), quantile(d$y, 0.95)) ~ pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95))))
  return(res)
}

analyze_block_41 <- function(d) {
  # Calculate the trimmed chi-square test of independence between x1 and y (5% trimmed)
  res <- list(tchisqtest_x1_y = chisq.test(table(cut(sort(d$x1)[26:974], breaks=3), cut(sort(d$y)[26:974], breaks=3))))
  return(res)
}

analyze_block_42 <- function(d) {
  # Calculate the Winsorized chi-square test of independence between x1 and y (5% Winsorized)
  res <- list(wchisqtest_x1_y = chisq.test(table(cut(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)), breaks=3), cut(pmin(pmax(d$y, quantile(d$y, 0.05)), quantile(d$y, 0.95)), breaks=3))))
  return(res)
}

analyze_block_43 <- function(d) {
  # Calculate the trimmed Kolmogorov-Smirnov test of normality for y (5% trimmed)
  res <- list(tkstest_y = ks.test(sort(d$y)[26:974], "pnorm", mean(sort(d$y)[26:974]), sd(sort(d$y)[26:974])))
  return(res)
}

analyze_block_44 <- function(d) {
  # Calculate the Winsorized Kolmogorov-Smirnov test of normality for x1 (5% Winsorized)
  res <- list(wkstest_x1 = ks.test(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)), "pnorm", mean(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95))), sd(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95)))))
  return(res)
}

analyze_block_45 <- function(d) {
  # Calculate the trimmed Shapiro-Wilk test of normality for y (5% trimmed)
  res <- list(tswtest_y = shapiro.test(sort(d$y)[26:974]))
  return(res)
}

analyze_block_46 <- function(d) {
  # Calculate the Winsorized Shapiro-Wilk test of normality for x1 (5% Winsorized)
  res <- list(wswtest_x1 = shapiro.test(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95))))
  return(res)
}

analyze_block_47 <- function(d) {
  # Calculate the trimmed Anderson-Darling test of normality for y (5% trimmed)
  res <- list(tadtest_y = ad.test(sort(d$y)[26:974]))
  return(res)
}

analyze_block_48 <- function(d) {
  # Calculate the Winsorized Anderson-Darling test of normality for x1 (5% Winsorized)
  res <- list(wadtest_x1 = ad.test(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95))))
  return(res)
}

analyze_block_49 <- function(d) {
  # Calculate the trimmed Lilliefors test of normality for y (5% trimmed)
  res <- list(tlftest_y = lillie.test(sort(d$y)[26:974]))
  return(res)
}

analyze_block_50 <- function(d) {
  # Calculate the Winsorized Lilliefors test of normality for x1 (5% Winsorized)
  res <- list(wlftest_x1 = lillie.test(pmin(pmax(d$x1, quantile(d$x1, 0.05)), quantile(d$x1, 0.95))))
  return(res)
}

# ---- main.R ----

d <- make_data()

res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d),
  analyze_block_49(d),
  analyze_block_50(d)
)

# Print the results
for (res in res_list) {
  print(res)
}
