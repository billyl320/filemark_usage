# analyze_block_57
res_57 <- analyze_block_57(d)

# analyze_block_58
res_58 <- {
  m <- lm(y ~ x1 + x2, data=d) # include x2 in the linear model
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# analyze_block_59
res_59 <- {
  cnt <- sum(d$x1 > 1) # count observations with x1 > 1 (not > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# analyze_block_60
res_60 <- {
  m <- lm(y ~ x1 + x2, data=d) # include x2 in the linear model
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# analyze_block_61
res_61 <- {
  mu <- mean(d$x3, na.rm=TRUE) # compute the mean of x3 with na.rm = TRUE so it is not NA
  sdv <- sd(d$x3, na.rm=TRUE)
  rng <- range(d$x3, na.rm=TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# analyze_block_62
res_62 <- {
  gm <- tapply(d$y, d$g, mean) # compute group means of y by g (mean, not median)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
