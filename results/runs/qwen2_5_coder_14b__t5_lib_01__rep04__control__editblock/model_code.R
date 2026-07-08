# ---- data generation ----
make_data <- function() {
  n <- 500
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n, min = -1, max = 1),
    g = sample(letters[1:3], size = n, replace = TRUE)
  )
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Summary statistics for x1
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  # Correlation matrix of x1 and x2
  cor(d[, c("x1", "x2")])
}

analyze_block_3 <- function(d) {
  # Mean and standard deviation of y
  mean(d$y), sd(d$y)
}

analyze_block_4 <- function(d) {
  # Histogram of y
  hist(d$y, main = "Histogram of y", xlab = "y")
}

analyze_block_5 <- function(d) {
  # Boxplot of y by g
  boxplot(y ~ g, data = d, main = "Boxplot of y by g", xlab = "Group", ylab = "y")
}

analyze_block_6 <- function(d) {
  # Scatter plot of x1 vs x2
  plot(x1 ~ x2, data = d, main = "Scatter plot of x1 vs x2", xlab = "x1", ylab = "x2")
}

analyze_block_7 <- function(d) {
  # Linear model of y on x1 and x2
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_8 <- function(d) {
  # Group means of y by g (mean)
  tapply(d$y, d$g, mean)
}

analyze_block_9 <- function(d) {
  # Standard deviation of y by g
  tapply(d$y, d$g, sd)
}

analyze_block_10 <- function(d) {
  # Proportion of positive x1 values
  mean(d$x1 > 0)
}

analyze_block_11 <- function(d) {
  # Quantiles of x2
  quantile(d$x2)
}

analyze_block_12 <- function(d) {
  # Cross-tabulation of g and a binary indicator for x1 > 0
  table(d$g, d$x1 > 0)
}

analyze_block_13 <- function(d) {
  # Summary statistics for x2
  summary(d$x2)
}

analyze_block_14 <- function(d) {
  # Pairwise correlation matrix of all variables
  cor(d[, c("x1", "x2", "y")])
}

analyze_block_15 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_16 <- function(d) {
  # Linear model of y on x1 and g
  summary(lm(y ~ x1 + g, data = d))
}

analyze_block_17 <- function(d) {
  # Mean and standard deviation of x1 by g
  tapply(d$x1, d$g, function(x) c(mean = mean(x), sd = sd(x)))
}

analyze_block_18 <- function(d) {
  # Group means of y by g (mean)
  tapply(d$y, d$g, mean)
}

analyze_block_19 <- function(d) {
  # Standard deviation of y by g
  tapply(d$y, d$g, sd)
}

analyze_block_20 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_21 <- function(d) {
  # Linear model of y on x1 and g
  summary(lm(y ~ x1 + g, data = d))
}

analyze_block_22 <- function(d) {
  # Mean and standard deviation of x1 by g
  tapply(d$x1, d$g, function(x) c(mean = mean(x), sd = sd(x)))
}

analyze_block_23 <- function(d) {
  # Group means of y by g (mean)
  tapply(d$y, d$g, mean)
}

analyze_block_24 <- function(d) {
  # Standard deviation of y by g
  tapply(d$y, d$g, sd)
}

analyze_block_25 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_26 <- function(d) {
  # Linear model of y on x1 and g
  summary(lm(y ~ x1 + g, data = d))
}

analyze_block_27 <- function(d) {
  # Mean and standard deviation of x1 by g
  tapply(d$x1, d$g, function(x) c(mean = mean(x), sd = sd(x)))
}

analyze_block_28 <- function(d) {
  # Group means of y by g (mean)
  tapply(d$y, d$g, mean)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
print(res_21)
print(res_22)
print(res_23)
print(res_24)
print(res_25)
print(res_26)
print(res_27)
print(res_28)
