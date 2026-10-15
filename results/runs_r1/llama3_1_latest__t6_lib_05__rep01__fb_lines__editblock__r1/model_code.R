>>>>>>> analyze_block_2
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

>>>>>>> analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
>>>>>>> REPLACE
analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

>>>>>>> analyze_block_50
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
>>>>>>> REPLACE
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

>>>>>>> analyze_block_73
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 73]
>>>>>>> REPLACE
analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

>>>>>>> analyze_block_76
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
>>>>>>> REPLACE
analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
