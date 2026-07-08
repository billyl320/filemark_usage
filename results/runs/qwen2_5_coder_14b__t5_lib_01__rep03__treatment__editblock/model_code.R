# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n, min = 0, max = 10)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + ifelse(g == "A", 5, -5) + rnorm(n, sd = 2)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Calculate mean and standard deviation of x1
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  # Calculate summary statistics for x2
  summary(d$x2)
}

analyze_block_3 <- function(d) {
  # Count the number of observations in each group
  table(d$g)
}

analyze_block_4 <- function(d) {
  # Correlation between x1 and y
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  # Linear model: y ~ x1
  lm(y ~ x1, data = d)
}

analyze_block_6 <- function(d) {
  # Predictions from the linear model in block 5
  predict(analyze_block_5(d))
}

analyze_block_7 <- function(d) {
  # Residuals from the linear model in block 5
  residuals(analyze_block_5(d))
}

analyze_block_8 <- function(d) {
  # Plot of x1 vs y
  plot(d$x1, d$y, main = "Plot of x1 vs y", xlab = "x1", ylab = "y")
}

analyze_block_9 <- function(d) {
  # Histogram of residuals from block 7
  hist(residuals(analyze_block_5(d)), main = "Histogram of Residuals", xlab = "Residuals")
}

analyze_block_10 <- function(d) {
  # Boxplot of y by group g
  boxplot(d$y ~ d$g, main = "Boxplot of y by Group", xlab = "Group", ylab = "y")
}

analyze_block_11 <- function(d) {
  # Summary statistics for residuals
  summary(residuals(analyze_block_5(d)))
}

analyze_block_12 <- function(d) {
  # ANOVA table for group g
  anova(lm(y ~ g, data = d))
}

analyze_block_13 <- function(d) {
  # Interaction plot between x1 and g
  interaction.plot(d$x1, d$g, d$y, fun = mean)
}

analyze_block_14 <- function(d) {
  # Pairwise comparisons for group g
  pairwise.t.test(d$y, d$g)
}

analyze_block_15 <- function(d) {
  # Count observations where x1 > 1
  cnt <- sum(d$x1 > 1)                 # [block 15]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_16 <- function(d) {
  # Summary statistics for group g
  by(d$y, d$g, summary)
}

analyze_block_17 <- function(d) {
  # Calculate mean and standard deviation of x2
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_18 <- function(d) {
  # Group-wise summary statistics for y
  by(d$y, d$g, summary)
}

analyze_block_19 <- function(d) {
  # Standardize x1 to have mean 0 and standard deviation 1
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_20 <- function(d) {
  # Count observations where x1 > 1
  cnt <- sum(d$x1 > 1)                 # [block 20]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_21 <- function(d) {
  # Linear model: y ~ x1 + x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_22 <- function(d) {
  # Predictions from the linear model in block 21
  predict(analyze_block_21(d))
}

analyze_block_23 <- function(d) {
  # Group-wise mean of y
  gm <- tapply(d$y, d$g, mean)       # [block 23]
  list(group_means_y = gm)
}

analyze_block_24 <- function(d) {
  # Standardize x2 to have mean 0 and standard deviation 1
  z_x2 <- scale(d$x2)
  list(z_x2 = z_x2)
}

analyze_block_25 <- function(d) {
  # Count observations where x1 > 1
  cnt <- sum(d$x1 > 1)                 # [block 25]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_26 <- function(d) {
  # Predictions from the linear model in block 21
  predict(analyze_block_21(d))
}

analyze_block_27 <- function(d) {
  # Residuals from the linear model in block 21
  residuals(analyze_block_21(d))
}

analyze_block_28 <- function(d) {
  # Plot of x1 vs y with group g as color
  plot(d$x1, d$y, col = ifelse(d$g == "A", "red", "blue"), main = "Plot of x1 vs y by Group", xlab = "x1", ylab = "y")
}

analyze_block_29 <- function(d) {
  # Histogram of residuals from block 27
  hist(residuals(analyze_block_21(d)), main = "Histogram of Residuals", xlab = "Residuals")
}

analyze_block_30 <- function(d) {
  # Boxplot of y by group g
  boxplot(d$y ~ d$g, main = "Boxplot of y by Group", xlab = "Group", ylab = "y")
}

analyze_block_31 <- function(d) {
  # Summary statistics for residuals
  summary(residuals(analyze_block_21(d)))
}

analyze_block_32 <- function(d) {
  # ANOVA table for group g
  anova(lm(y ~ g, data = d))
}

analyze_block_33 <- function(d) {
  # Interaction plot between x1 and g
  interaction.plot(d$x1, d$g, d$y, fun = mean)
}

analyze_block_34 <- function(d) {
  # Pairwise comparisons for group g
  pairwise.t.test(d$y, d$g)
}

analyze_block_35 <- function(d) {
  # Count observations where x1 > 1
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_36 <- function(d) {
  # Summary statistics for group g
  by(d$y, d$g, summary)
}

analyze_block_37 <- function(d) {
  # Calculate mean and standard deviation of x2
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_38 <- function(d) {
  # Group-wise summary statistics for y
  by(d$y, d$g, summary)
}

analyze_block_39 <- function(d) {
  # Standardize x1 to have mean 0 and standard deviation 1
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_40 <- function(d) {
  # Count observations where x1 > 1
  cnt <- sum(d$x1 > 1)                 # [block 40]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_41 <- function(d) {
  # Linear model: y ~ x1 + x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_42 <- function(d) {
  # Predictions from the linear model in block 41
  predict(analyze_block_41(d))
}

analyze_block_43 <- function(d) {
  # Group-wise mean of y
  gm <- tapply(d$y, d$g, mean)       # [block 43]
  list(group_means_y = gm)
}

analyze_block_44 <- function(d) {
  # Standardize x2 to have mean 0 and standard deviation 1
  z_x2 <- scale(d$x2)
  list(z_x2 = z_x2)
}

analyze_block_45 <- function(d) {
  # Count observations where x1 > 1
  cnt <- sum(d$x1 > 1)                 # [block 45]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_46 <- function(d) {
  # Predictions from the linear model in block 41
  predict(analyze_block_41(d))
}

analyze_block_47 <- function(d) {
  # Residuals from the linear model in block 41
  residuals(analyze_block_41(d))
}

analyze_block_48 <- function(d) {
  # Group-wise mean of y
  gm <- tapply(d$y, d$g, mean)       # [block 48]
  list(group_means_y = gm)
}

# ---- driver code ----
set.seed(123)  # For reproducibility

d <- make_data()

results <- list(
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

# Print results for verification
print(results)
