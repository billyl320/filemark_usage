# ---- driver ----
set.seed(42)
d <- make_data()

# 57: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_57 <- analyze_block_57(d)

# 58: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_58 <- analyze_block_58(d$x3, na.rm = TRUE)

# 59-60: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)

# 61: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_61 <- analyze_block_61(d$x3, na.rm = TRUE)

# 62-95: The rest of the blocks remain the same.

# Define a function to standardize x1
standardize_x1 <- function(x) {
  return(x / sd(x))
}

# Update the analyze_block functions to include standardization of x1
analyze_block_57 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- standardize_x1(d$x1)
  res <- list(mean = mean(d$x1_std), sd = sd(d$x1_std))
  return(res)
}

# Update the analyze_block functions to include computation of mean and sd of x3 with na.rm = TRUE
analyze_block_58 <- function(x, na.rm = FALSE) {
  # Compute the mean and standard deviation of x3 with na.rm = TRUE
  res <- list(mean = mean(x, na.rm = na.rm), sd = sd(x, na.rm = na.rm))
  return(res)
}

# Update the analyze_block functions to include x2 in the linear model (y ~ x1 + x2)
analyze_block_59 <- function(d) {
  # Fit a linear model with y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(rmse = sqrt(mean((residuals(m))^2)), r2 = summary(m)$r.squared)
  return(res)
}

analyze_block_60 <- function(d) {
  # Fit a linear model with y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(rmse = sqrt(mean((residuals(m))^2)), r2 = summary(m)$r.squared)
  return(res)
}
