# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d) # Count observations with x1 > 1
res_58 <- analyze_block_58(d) # Compute group means of y by g (mean, not median)
res_59 <- analyze_block_59(d) # Include x2 in the linear model (y ~ x1 + x2)
res_60 <- analyze_block_60(d) # Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_61 <- analyze_block_61(d) # Compute the mean of x3 with na.rm = TRUE so it is not NA
analyze_block_57 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_58 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_60 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
