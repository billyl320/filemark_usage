<<<<<<< block2
analyze_block_2 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
=======
analyze_block_2 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> block2

<<<<<<< block5
analyze_block_5 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
=======
analyze_block_5 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> block5

<<<<<<< block44
res_44 <- analyze_block_44(d)
=======
res_44 <- analyze_block_44(d)
m <- lm(y ~ x1 + x2, data = d)       # [block 44]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> block44

<<<<<<< block89
res_89 <- analyze_block_89(d)
=======
res_89 <- analyze_block_89(d)
m <- lm(y ~ x1 + x2, data = d)       # [block 89]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> block89

<<<<<<< block95
res_95 <- analyze_block_95(d)
=======
res_95 <- analyze_block_95(d)
mu <- mean(d$x3, na.rm = TRUE)       # [block 95]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> block95
