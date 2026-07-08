# ---- data generation ----

make_data <- function() {
  n <- 500
  d <- data.frame(
    y = rnorm(n),
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:4], n, replace = TRUE)
  )
  # Introduce some missing values in x3 for demonstration purposes
  d$x3 <- rnorm(n)
  d$x3[sample(1:n, 50)] <- NA
  
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  cor(d[, c("y", "x1", "x2")])
}

analyze_block_3 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_4 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_5 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_6 <- function(d) {
  hist(d$x1, main = "Histogram of x1")
}

analyze_block_7 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of y vs x1", xlab = "x1", ylab = "y")
}

analyze_block_8 <- function(d) {
  density(d$x1)
}

analyze_block_9 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_10 <- function(d) {
  table(d$g)
}

analyze_block_11 <- function(d) {
  sd(d$x1)
}

analyze_block_12 <- function(d) {
  var(d$x1)
}

analyze_block_13 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_14 <- function(d) {
  median(d$x1, na.rm = TRUE)
}

analyze_block_15 <- function(d) {
  range(d$x1, na.rm = TRUE)
}

analyze_block_16 <- function(d) {
  sdz <- sd(d$x1)
  d$x1_standardized <- d$x1 / sdz
  list(sdz = sdz, x1_standardized = d$x1_standardized)
}

analyze_block_17 <- function(d) {
  sum(d$x1 > 1, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  lm(y ~ x1 + x2, data = d)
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

# Print results for verification
print(res_16)  # Standardization of x1
print(res_17)  # Count of observations with x1 > 1
print(res_18)  # Linear model with y ~ x1 + x2
