# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)

res_58 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

res_61 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

res_63 <- {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_62 <- {
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_91 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
