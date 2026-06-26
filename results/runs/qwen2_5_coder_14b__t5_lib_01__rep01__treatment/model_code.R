# ---- seed.R ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Calculate the mean of x1
  list(mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  # Calculate the standard deviation of x2
  list(sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  # Calculate the proportion of group A
  list(prop_A = sum(d$g == "A") / nrow(d))
}

analyze_block_4 <- function(d) {
  # Calculate the correlation between x1 and y
  list(cor_x1_y = cor(d$x1, d$y))
}

analyze_block_5 <- function(d) {
  # Calculate the regression coefficients of y on x1 and x2
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_6 <- function(d) {
  # Calculate the mean of y for group A
  list(mean_y_A = mean(d$y[d$g == "A"]))
}

analyze_block_7 <- function(d) {
  # Calculate the mean of y for group B
  list(mean_y_B = mean(d$y[d$g == "B"]))
}

analyze_block_8 <- function(d) {
  # Calculate the t-test between group A and group B
  t.test(y ~ g, data = d)$p.value
}

analyze_block_9 <- function(d) {
  # Calculate the ANOVA for y with group as a factor
  anova(lm(y ~ g, data = d))$coefficients
}

analyze_block_10 <- function(d) {
  # Calculate the mean of x1 for group A
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}

analyze_block_11 <- function(d) {
  # Calculate the mean of x1 for group B
  list(mean_x1_B = mean(d$x1[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  # Calculate the t-test between x1 in group A and group B
  t.test(x1 ~ g, data = d)$p.value
}

analyze_block_13 <- function(d) {
  # Calculate the ANOVA for x1 with group as a factor
  anova(lm(x1 ~ g, data = d))$coefficients
}

analyze_block_14 <- function(d) {
  # Calculate the mean of x2 for group A
  list(mean_x2_A = mean(d$x2[d$g == "A"]))
}

analyze_block_15 <- function(d) {
  # Count number of observations where x1 > 1
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_16 <- function(d) {
  # Calculate the mean of y for group A and B combined
  list(mean_y_AB = mean(d$y))
}

analyze_block_17 <- function(d) {
  # Calculate the standard deviation of x1
  list(sd_x1 = sd(d$x1))
}

analyze_block_18 <- function(d) {
  # Group-wise summary of y by group g
  list(gm_y_g = tapply(d$y, d$g, mean))
}

analyze_block_19 <- function(d) {
  # Standardize x1 to unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_20 <- function(d) {
  # Count number of observations where x1 > 1
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_21 <- function(d) {
  # Two-predictor linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_22 <- function(d) {
  # Calculate the mean of x1 for group A
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}

analyze_block_23 <- function(d) {
  # Group-wise summary of y by group g (means instead of medians)
  list(gm_y_g = tapply(d$y, d$g, mean))
}

analyze_block_24 <- function(d) {
  # Standardize x1 to unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_25 <- function(d) {
  # Count number of observations where x1 > 1
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_26 <- function(d) {
  # Two-predictor linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_27 <- function(d) {
  # Calculate the mean of x1 for group A
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}

analyze_block_28 <- function(d) {
  # Group-wise summary of y by group g (means instead of medians)
  list(gm_y_g = tapply(d$y, d$g, mean))
}

analyze_block_29 <- function(d) {
  # Standardize x1 to unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_30 <- function(d) {
  # Count number of observations where x1 > 1
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_31 <- function(d) {
  # Two-predictor linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_32 <- function(d) {
  # Calculate the mean of x1 for group A
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}

analyze_block_33 <- function(d) {
  # Group-wise summary of y by group g (means instead of medians)
  list(gm_y_g = tapply(d$y, d$g, mean))
}

analyze_block_34 <- function(d) {
  # Standardize x1 to unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_35 <- function(d) {
  # Count number of observations where x1 > 1
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_36 <- function(d) {
  # Two-predictor linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_37 <- function(d) {
  # Calculate the mean of x1 for group A
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}

analyze_block_38 <- function(d) {
  # Group-wise summary of y by group g (means instead of medians)
  list(gm_y_g = tapply(d$y, d$g, mean))
}

analyze_block_39 <- function(d) {
  # Standardize x1 to unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_40 <- function(d) {
  # Count number of observations where x1 > 1
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_41 <- function(d) {
  # Two-predictor linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_42 <- function(d) {
  # Calculate the mean of x1 for group A
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}

analyze_block_43 <- function(d) {
  # Group-wise summary of y by group g (means instead of medians)
  list(gm_y_g = tapply(d$y, d$g, mean))
}

analyze_block_44 <- function(d) {
  # Standardize x1 to unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_45 <- function(d) {
  # Count number of observations where x1 > 1
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_46 <- function(d) {
  # Two-predictor linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_47 <- function(d) {
  # Calculate the mean of x1 for group A
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}

analyze_block_48 <- function(d) {
  # Group-wise summary of y by group g (means instead of medians)
  list(gm_y_g = tapply(d$y, d$g, mean))
}

# ---- driver code ----

d <- make_data()

res <- list(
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
  analyze_block_48(d)
)

# Print the results
print(res)
