# ---- libraries ----

library(dplyr)
library(tidyr)

# ---- data generation ----
make_data <- function() {
  n <- 1000
  
  # Generate random variables
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  
  # Generate y based on a linear relationship with x1 and x2, plus some noise
  beta0 <- 2
  beta1 <- 0.5
  beta2 <- -0.3
  sigma <- 5
  
  y <- beta0 + beta1 * x1 + beta2 * x2 + rnorm(n, mean = 0, sd = sigma)
  
  # Generate group variable g with some missing values
  g <- sample(letters[1:4], n, replace = TRUE)
  g[sample(1:n, size = round(0.1 * n))] <- NA
  
  # Create a data frame
  d <- data.frame(x1 = x1, x2 = x2, y = y, g = g)
  
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  res <- d %>%
    group_by(g) %>%
    summarise(mean_y = mean(y, na.rm = TRUE))
  return(res)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  res <- list(sdz = sd(z), mnz = mean(z))
  return(res)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  res <- list(cnt = cnt, prop = prop)
  return(res)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  res <- list(rmse = rmse, r2 = r2)
  return(res)
}

analyze_block_5 <- function(d) {
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  res <- list(sdz = sd(z), mnz = mean(z))
  return(res)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
