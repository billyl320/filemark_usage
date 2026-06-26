# ---- functions ----

make_data <- function() {
  # Generate some sample data
  n <- 100
  d <- data.frame(
    y = rnorm(n),
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  return(d)
}

analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_standardized <- d$x1 / sd(d$x1)
  return(list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1)))
}

analyze_block_2 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  return(list(group_means = gm, group_counts = counts))
}

analyze_block_3 <- function(d) {
  # Standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sdz = sdz, mnz = mnz))
}

analyze_block_4 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  return(list(count_x1_gt_1 = cnt, proportion_x1_gt_1 = prop))
}

analyze_block_5 <- function(d) {
  # Two-predictor linear model with x1 and x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
