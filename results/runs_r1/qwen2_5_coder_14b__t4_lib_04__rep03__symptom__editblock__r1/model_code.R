<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 1]
>>>>>>> REPLACE

<<<<<<< SEARCH
  list(gm = gm, counts = counts)
=======
  list(gm = tapply(d$y, d$g, mean), counts = counts)
>>>>>>> REPLACE

<<<<<<< SEARCH
  list(sdz = sdz, mnz = mnz)
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 6]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< SEARCH
  list(rmse = rmse, r2 = r2, n = nrow(d))
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 8]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE
