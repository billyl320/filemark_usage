  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  m <- lm(y ~ x1 + x2, data = d)            # [block 13]
  m <- lm(y ~ x1 + x2, data = d)            # [block 33]
  cnt <- sum(d$x1 > 1)                 # [block 22]
# ---- seed.R ----

set.seed(42)

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = 2 * d$x1 + 3 * d$x2 + rnorm(n)
  )
  
  # Standardize x1 to have unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  
  return(d)
}

# Analyze block functions

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_3 <- function(d) {
  lm(y ~ x1 + x2, data = d) # [block 13]
}

analyze_block_4 <- function(d) {
  predict(analyze_block_3(d), newdata = d)
}

analyze_block_5 <- function(d) {
  residuals(analyze_block_3(d))
}

analyze_block_6 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d)) # [block 14]
}

analyze_block_7 <- function(d) {
  anova(lm(y ~ x1 + x2, data = d)) # [block 15]
}

analyze_block_8 <- function(d) {
  plot(d$x1, d$y, main = "Plot of y vs x1")
}

analyze_block_9 <- function(d) {
  plot(d$x2, d$y, main = "Plot of y vs x2")
}

analyze_block_10 <- function(d) {
  pairs(~ x1 + x2 + y, data = d)
}

analyze_block_11 <- function(d) {
  hist(d$x1, main = "Histogram of x1")
}

analyze_block_12 <- function(d) {
  hist(d$x2, main = "Histogram of x2")
}

analyze_block_13 <- function(d) {
  lm(y ~ x1 + x2, data = d) # [block 13]
}

analyze_block_14 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d)) # [block 14]
}

analyze_block_15 <- function(d) {
  anova(lm(y ~ x1 + x2, data = d)) # [block 15]
}

analyze_block_16 <- function(d) {
  plot(d$x1, d$y, main = "Plot of y vs x1")
}

analyze_block_17 <- function(d) {
  plot(d$x2, d$y, main = "Plot of y vs x2")
}

analyze_block_18 <- function(d) {
  pairs(~ x1 + x2 + y, data = d)
}

analyze_block_19 <- function(d) {
  hist(d$x1, main = "Histogram of x1")
}

analyze_block_20 <- function(d) {
  hist(d$x2, main = "Histogram of x2")
}

analyze_block_21 <- function(d) {
  lm(y ~ x1 + x2, data = d) # [block 21]
}

analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 22]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_23 <- function(d) {
  lm(y ~ x1 + x2, data = d) # [block 23]
}

# Additional blocks can be added similarly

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

# Additional results can be added similarly
