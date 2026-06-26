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
  predict(lm(y ~ x1, data = d), newdata = data.frame(x1 = seq(min(d$x1), max(d$x1), length.out = 10)))
}

analyze_block_7 <- function(d) {
  # Residuals from the linear model in block 5
  residuals(lm(y ~ x1, data = d))
}

analyze_block_8 <- function(d) {
  # Summary of the linear model in block 5
  summary(lm(y ~ x1, data = d))
}

analyze_block_9 <- function(d) {
  # Plot of y vs x1 with regression line
  plot(d$x1, d$y, main = "Plot of y vs x1", xlab = "x1", ylab = "y")
  abline(lm(y ~ x1, data = d), col = "red")
}

analyze_block_10 <- function(d) {
  # Plot of group means
  boxplot(y ~ g, data = d, main = "Boxplot of y by Group", xlab = "Group", ylab = "y")
}

analyze_block_11 <- function(d) {
  # ANOVA to test for differences in group means
  aov(y ~ g, data = d)
}

analyze_block_12 <- function(d) {
  # Multiple regression: y ~ x1 + x2
  lm(y ~ x1 + x2, data = d)
}

analyze_block_13 <- function(d) {
  # Summary of the multiple regression model in block 12
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_14 <- function(d) {
  # Predictions from the multiple regression model in block 12
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = seq(min(d$x1), max(d$x1), length.out = 10), x2 = mean(d$x2)))
}

analyze_block_15 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_16 <- function(d) {
  # Plot of x1 vs y with points colored by group
  plot(d$x1, d$y, col = ifelse(d$g == "A", "red", "blue"), main = "Plot of y vs x1 by Group", xlab = "x1", ylab = "y")
}

analyze_block_17 <- function(d) {
  # Calculate mean and standard deviation of x3 (assuming x3 is missing, add it as a placeholder)
  x3 <- rnorm(n)
  list(mean_x3 = mean(x3), sd_x3 = sd(x3))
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
  # Calculate the proportion of observations where x1 > 1
  prop <- sum(d$x1 > 1) / nrow(d)
  list(proportion_x1_greater_than_1 = prop)
}

analyze_block_21 <- function(d) {
  # Linear model: y ~ x1 + g
  lm(y ~ x1 + g, data = d)
}

analyze_block_22 <- function(d) {
  # Summary of the linear model in block 21
  summary(lm(y ~ x1 + g, data = d))
}

analyze_block_23 <- function(d) {
  # Group-wise mean of y
  gm <- tapply(d$y, d$g, mean)
  list(group_means_y = gm)
}

analyze_block_24 <- function(d) {
  # Standardize x1 within each group
  d$x1_scaled <- ave(d$x1, d$g, FUN = scale)
  list(x1_scaled_by_group = d$x1_scaled)
}

analyze_block_25 <- function(d) {
  # Calculate the proportion of observations where x1 > 1 within each group
  prop_by_group <- by(d$x1, d$g, function(x) sum(x > 1) / length(x))
  list(proportion_x1_greater_than_1_by_group = prop_by_group)
}

analyze_block_26 <- function(d) {
  # Linear model: y ~ x1 + x2 + g
  lm(y ~ x1 + x2 + g, data = d)
}

analyze_block_27 <- function(d) {
  # Summary of the linear model in block 26
  summary(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_28 <- function(d) {
  # Predictions from the multiple regression model in block 26
  predict(lm(y ~ x1 + x2 + g, data = d), newdata = data.frame(x1 = seq(min(d$x1), max(d$x1), length.out = 10), x2 = mean(d$x2), g = "A"))
}

analyze_block_29 <- function(d) {
  # Residuals from the multiple regression model in block 26
  residuals(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_30 <- function(d) {
  # Plot of y vs x1 with points colored by group and regression lines for each group
  plot(d$x1, d$y, col = ifelse(d$g == "A", "red", "blue"), main = "Plot of y vs x1 by Group with Regression Lines", xlab = "x1", ylab = "y")
  abline(lm(y ~ x1 + g, data = d), col = c("red", "blue"))
}

analyze_block_31 <- function(d) {
  # ANOVA to test for differences in group means after adjusting for x1
  aov(y ~ g + x1, data = d)
}

analyze_block_32 <- function(d) {
  # Multiple regression: y ~ x1 + x2 + g + x1:g
  lm(y ~ x1 + x2 + g + x1:g, data = d)
}

analyze_block_33 <- function(d) {
  # Summary of the interaction model in block 32
  summary(lm(y ~ x1 + x2 + g + x1:g, data = d))
}

analyze_block_34 <- function(d) {
  # Predictions from the interaction model in block 32
  predict(lm(y ~ x1 + x2 + g + x1:g, data = d), newdata = data.frame(x1 = seq(min(d$x1), max(d$x1), length.out = 10), x2 = mean(d$x2), g = "A"))
}

analyze_block_35 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_36 <- function(d) {
  # Plot of y vs x2 with points colored by group and regression lines for each group
  plot(d$x2, d$y, col = ifelse(d$g == "A", "red", "blue"), main = "Plot of y vs x2 by Group with Regression Lines", xlab = "x2", ylab = "y")
  abline(lm(y ~ x2 + g, data = d), col = c("red", "blue"))
}

analyze_block_37 <- function(d) {
  # ANOVA to test for differences in group means after adjusting for x2
  aov(y ~ g + x2, data = d)
}

analyze_block_38 <- function(d) {
  # Multiple regression: y ~ x1 + x2 + g + x2:g
  lm(y ~ x1 + x2 + g + x2:g, data = d)
}

analyze_block_39 <- function(d) {
  # Summary of the interaction model in block 38
  summary(lm(y ~ x1 + x2 + g + x2:g, data = d))
}

analyze_block_40 <- function(d) {
  # Predictions from the interaction model in block 38
  predict(lm(y ~ x1 + x2 + g + x2:g, data = d), newdata = data.frame(x1 = mean(d$x1), x2 = seq(min(d$x2), max(d$x2), length.out = 10), g = "A"))
}

# ---- driver code ----
set.seed(42)
d <- make_data()

results <- list(
  block_1 = analyze_block_1(d),
  block_2 = analyze_block_2(d),
  block_3 = analyze_block_3(d),
  block_4 = analyze_block_4(d),
  block_5 = analyze_block_5(d),
  block_6 = analyze_block_6(d),
  block_7 = analyze_block_7(d),
  block_8 = analyze_block_8(d),
  block_9 = analyze_block_9(d),
  block_10 = analyze_block_10(d),
  block_11 = analyze_block_11(d),
  block_12 = analyze_block_12(d),
  block_13 = analyze_block_13(d),
  block_14 = analyze_block_14(d),
  block_15 = analyze_block_15(d),
  block_16 = analyze_block_16(d),
  block_17 = analyze_block_17(d),
  block_18 = analyze_block_18(d),
  block_19 = analyze_block_19(d),
  block_20 = analyze_block_20(d),
  block_21 = analyze_block_21(d),
  block_22 = analyze_block_22(d),
  block_23 = analyze_block_23(d),
  block_24 = analyze_block_24(d),
  block_25 = analyze_block_25(d),
  block_26 = analyze_block_26(d),
  block_27 = analyze_block_27(d),
  block_28 = analyze_block_28(d),
  block_29 = analyze_block_29(d),
  block_30 = analyze_block_30(d),
  block_31 = analyze_block_31(d),
  block_32 = analyze_block_32(d),
  block_33 = analyze_block_33(d),
  block_34 = analyze_block_34(d),
  block_35 = analyze_block_35(d),
  block_36 = analyze_block_36(d),
  block_37 = analyze_block_37(d),
  block_38 = analyze_block_38(d),
  block_39 = analyze_block_39(d),
  block_40 = analyze_block_40(d)
)

# Print results
print(results)
