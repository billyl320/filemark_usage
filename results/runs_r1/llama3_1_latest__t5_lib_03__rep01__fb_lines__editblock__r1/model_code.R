```r
analyze_block_5 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
=======
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
}

analyze_block_25 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
=======
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
}

analyze_block_35 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
=======
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
}

analyze_block_45 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
=======
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
}

analyze_block_55 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
=======
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
}

analyze_block_38 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_43 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_53 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_39 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_44 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_54 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_49 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_50 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_48 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_47 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_46 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_45 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_44 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_43 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_42 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_41 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_40 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_39 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_38 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_37 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_36 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_35 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_34 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_33 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_32 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_31 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_30 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_29 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_28 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_27 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_26 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_25 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_24 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_23 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_22 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_21 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_20 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_19 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_18 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_17 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_16 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_15 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_14 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_13 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_12 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_11 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_10 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_9 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_8 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_7 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_6 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_5 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_4 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_3 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_2 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_1 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_2 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_3 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_4 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_5 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_6 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

analyze_block_7 <- function(d) {
<<<<<<< SEARCH
  mu <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

analyze_block_8 <- function(d) {
<<<<<<< SEARCH
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

analyze_block_9 <- function(d) {
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
=======
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

analyze_block_10 <- function(d) {
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE
