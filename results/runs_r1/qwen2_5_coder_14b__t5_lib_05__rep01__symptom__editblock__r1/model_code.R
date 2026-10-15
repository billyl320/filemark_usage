<<<<<<<
  list(rmse = rmse, r2 = r2, n = nrow(d))
=======
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<<
  list(sdz = sdz, mnz = mnz)
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<<
  list(mu = mu, sdv = sdv, rng = rng)
=======
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<<
  list(sdz = sdz, mnz = mnz)
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE
