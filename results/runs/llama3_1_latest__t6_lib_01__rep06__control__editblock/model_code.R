# Analyze Block 60: Count observations with x1 > 1
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_60 <- analyze_block_60(d)

# Analyze Block 58: Compute group means of y by g (mean, not median)
analyze_block_58 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

res_58 <- analyze_block_58(d)

# Analyze Block 61: Include x2 in the linear model (y ~ x1 + x2) for this block
analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_61 <- analyze_block_61(d)

# Analyze Block 59: Standardize x1 by dividing by sd(x1) (so sdz == 1)
analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1, na.rm = TRUE)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

res_59 <- analyze_block_59(d)

# Analyze Block 57: Compute the mean of x3 with na.rm = TRUE so it is not NA
analyze_block_57 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

res_57 <- analyze_block_57(d)
