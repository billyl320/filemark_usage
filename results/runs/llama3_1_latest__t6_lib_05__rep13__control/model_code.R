# Analyze block 57
res_57 <- analyze_block_57(d)

# Analyze block 58
res_58 <- {
  d$x3_mean <- mean(d$x3, na.rm = TRUE)
  list(x3_mean = d$x3_mean)
}

# Analyze block 59
res_59 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# Analyze block 60
res_60 <- {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 61
res_61 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
