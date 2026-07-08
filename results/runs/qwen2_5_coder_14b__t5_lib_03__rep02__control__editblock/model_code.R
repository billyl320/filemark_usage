# ---- data generation ----

make_data <- function() {
  n <- 500
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- sample(c("A", "B", "C"), size = n, replace = TRUE)
  x3 <- rnorm(n, mean = 5, sd = 1)
  x3[sample(1:n, size = 50)] <- NA  # Introduce some missing values in x3
  y <- 2 * x1 + ifelse(x2 == "A", 1, -1) + rnorm(n, mean = 0, sd = 1)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Your code here
}

analyze_block_2 <- function(d) {
  # Your code here
}

analyze_block_3 <- function(d) {
  # Your code here
}

analyze_block_4 <- function(d) {
  # Your code here
}

analyze_block_5 <- function(d) {
  # Your code here
}

analyze_block_6 <- function(d) {
  # Your code here
}

analyze_block_7 <- function(d) {
  # Your code here
}

analyze_block_8 <- function(d) {
  # Your code here
}

analyze_block_9 <- function(d) {
  # Your code here
}

analyze_block_10 <- function(d) {
  # Your code here
}

analyze_block_11 <- function(d) {
  # Your code here
}

analyze_block_12 <- function(d) {
  # Your code here
}

analyze_block_13 <- function(d) {
  # Your code here
}

analyze_block_14 <- function(d) {
  # Your code here
}

analyze_block_15 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_16 <- function(d) {
  # Your code here
}

analyze_block_17 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt, prop = cnt / nrow(d))
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_20 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_21 <- function(d) {
  # Your code here
}

analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt, prop = cnt / nrow(d))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_25 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# Additional blocks would follow the same pattern...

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
# Additional results would follow the same pattern...

# Print results for verification
print(res_15)  # Example of a result with changes applied
print(res_18)  # Example of a result with changes applied
