# Analyze blocks 80-95

res_80 <- analyze_block_80(d)
res_81 <- analyze_block_81(d)
res_82 <- analyze_block_82(d)
res_83 <- analyze_block_83(d)
res_84 <- analyze_block_84(d)
res_85 <- analyze_block_85(d)
res_86 <- analyze_block_86(d)

# Block 87
analyze_block_87 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # Compute the mean of x3 with na.rm = TRUE
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

res_87 <- analyze_block_87(d)

# Block 88
analyze_block_88 <- function(d) {
  gm <- tapply(d$y, d$g, mean) # Compute group means of y by g (mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

res_88 <- analyze_block_88(d)

# Block 89
analyze_block_89 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardize x1 by dividing by sd(x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

res_89 <- analyze_block_89(d)

# Block 90
analyze_block_90 <- function(d) {
  cnt <- sum(d$x1 > 1) # Count observations with x1 > 1 (not > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_90 <- analyze_block_90(d)

# Block 91
analyze_block_91 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Include x2 in the linear model (y ~ x1 + x2)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

res_91 <- analyze_block_91(d)

# Block 92
analyze_block_92 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # Compute the mean of x3 with na.rm = TRUE
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

res_92 <- analyze_block_92(d)

# Block 93
analyze_block_93 <- function(d) {
  gm <- tapply(d$y, d$g, mean) # Compute group means of y by g (mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

res_93 <- analyze_block_93(d)

# Block 94
analyze_block_94 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardize x1 by dividing by sd(x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

res_94 <- analyze_block_94(d)

# Block 95
analyze_block_95 <- function(d) {
  cnt <- sum(d$x1 > 1) # Count observations with x1 > 1 (not > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_95 <- analyze_block_95(d)

# Save results
save(res_80, res_81, res_82, res_83, res_84, res_85, res_86,
     res_87, res_88, res_89, res_90, res_91, res_92, res_93, res_94, res_95,
     file = "results.RData")
