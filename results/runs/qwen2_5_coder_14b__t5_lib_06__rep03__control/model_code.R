# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  
  # Introduce some missing values in x3
  d$x3 <- ifelse(runif(n) < 0.1, NA, rnorm(n))
  
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_3 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_4 <- function(d) {
  mean(d$x1)
}

analyze_block_5 <- function(d) {
  sd(d$x1)
}

analyze_block_6 <- function(d) {
  median(d$y)
}

analyze_block_7 <- function(d) {
  quantile(d$y, c(0.25, 0.5, 0.75))
}

analyze_block_8 <- function(d) {
  t.test(d$y ~ d$g)
}

analyze_block_9 <- function(d) {
  aov(y ~ g, data = d)
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_11 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0, 1)))
}

analyze_block_12 <- function(d) {
  confint(lm(y ~ x1 + x2, data = d))
}

analyze_block_13 <- function(d) {
  anova(lm(y ~ x1 + x2, data = d))
}

analyze_block_14 <- function(d) {
  summary(lm(x1 ~ x2, data = d))
}

analyze_block_15 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_16 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_17 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_20 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_21 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_22 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ... (continue this pattern for all blocks up to block 55)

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
# ... (continue this pattern for all results up to res_55)

# Print some results to verify
print(res_17)  # Mean of x3 with na.rm = TRUE
print(res_18)  # Group means of y by g
