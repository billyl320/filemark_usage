# ---- driver ----
set.seed(42)
d <- make_data()

# Compute group means of y by g (mean, not median)
res_57 <- analyze_block_57(d)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_61 <- analyze_block_61(d)

# Include x2 in the linear model (y ~ x1 + x2) for this block
res_58 <- analyze_block_58(d)

# Count observations with x1 > 1 (not > 0)
res_62 <- analyze_block_62(d)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_91 <- analyze_block_91(d)
analyze_block_57 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_61 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_58 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_62 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_91 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
