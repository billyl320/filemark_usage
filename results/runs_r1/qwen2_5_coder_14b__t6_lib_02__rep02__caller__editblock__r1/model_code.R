<<<<<<< SEARCH
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 20]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
=======
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 29]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 29]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 39]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 39]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 47]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
=======
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 47]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 61]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 61]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
