<<<<<<< analyze_block_2
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 5]
>>>>>>> REPLACE
analyze_block_95 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_4
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 4]
>>>>>>> REPLACE
analyze_block_94 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 94]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

<<<<<<< analyze_block_9
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 9]
>>>>>>> REPLACE
analyze_block_49 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

<<<<<<< analyze_block_10
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 10]
>>>>>>> REPLACE
analyze_block_35 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 35]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_20
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 20]
>>>>>>> REPLACE
analyze_block_45 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 45]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_30
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 30]
>>>>>>> REPLACE
analyze_block_65 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 65]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_40
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 40]
>>>>>>> REPLACE
analyze_block_70 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 70]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_50
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 50]
>>>>>>> REPLACE
analyze_block_75 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 75]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_60
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 60]
>>>>>>> REPLACE
analyze_block_80 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 80]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_70
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 70]
>>>>>>> REPLACE
analyze_block_85 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 85]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_80
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 80]
>>>>>>> REPLACE
analyze_block_90 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 90]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_90
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 90]
>>>>>>> REPLACE
analyze_block_95 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
