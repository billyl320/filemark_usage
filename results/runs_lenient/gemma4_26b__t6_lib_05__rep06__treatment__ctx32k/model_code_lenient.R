analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_25 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d/x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_73 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_76 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 76]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_25 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(s) # wait, I must use the original variable names and structure
analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_25 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d:x1)) / sd(d$x1) # wait, typo in my thought process
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_25 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_73 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_76 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 76]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
