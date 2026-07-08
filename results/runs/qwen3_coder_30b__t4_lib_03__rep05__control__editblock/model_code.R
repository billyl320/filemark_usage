<<<<<<< SEARCH
analyze_block_12 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
=======
analyze_block_12 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 12]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_15 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 15]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
=======
analyze_block_15 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 15]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_16 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 16]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_16 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 16]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_14 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
=======
analyze_block_14 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_10 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 10]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
=======
analyze_block_10 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 10]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_11 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 11]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_11 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 11]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_13 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 13]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_13 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 13]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_17 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
=======
analyze_block_17 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_18 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 18]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_18 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 18]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_5 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
=======
analyze_block_5 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_6 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 6]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_6 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 6]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_9 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 9]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
=======
analyze_block_9 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 9]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_1 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 1]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_1 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 1]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_2 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 2]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_2 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 2]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_3 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 3]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_3 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 3]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_4 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 4]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_4 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 4]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_7 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 7]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_7 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 7]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_8 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 8]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_8 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 8]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_10 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 10]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
=======
analyze_block_10 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 10]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_11 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 11]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_11 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 11]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_12 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 12]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
=======
analyze_block_12 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 12]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_13 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 13]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_13 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 13]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_14 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
=======
analyze_block_14 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_15 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 15]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
=======
analyze_block_15 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 15]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_16 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 16]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_16 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 16]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_17 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
=======
analyze_block_17 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_18 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 18]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_18 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 18]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_19 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 19]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_19 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 19]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 20]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 20]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_21 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 21]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_21 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 21]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_22 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 22]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_22 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 22]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_23 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 23]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_23 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 23]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_24 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 24]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_24 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 24]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_25 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 25]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_25 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 25]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_26 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 26]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_26 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 26]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_27 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 27]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_27 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 27]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_28 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 28]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_28 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 28]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_29 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 29]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_29 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 29]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_30 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 30]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_30 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 30]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_31 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 31]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_31 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 31]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_32 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 32]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_32 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 32]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_33 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 33]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_33 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 33]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_34 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 34]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_34 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 34]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_35 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 35]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_35 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 35]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_36 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 36]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_36 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 36]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_37 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 37]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_37 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 37]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_38 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 38]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_38 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 38]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_39 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 39]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_39 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 39]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_40 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 40]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_40 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 40]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_41 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 41]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_41 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 41]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_42 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 42]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_42 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 42]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_43 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 43]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_43 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 43]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_44 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 44]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_44 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 44]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 45]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 45]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_46 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 46]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_46 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 46]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_47 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 47]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_47 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 47]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_48 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 48]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_48 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 48]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_49 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 49]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_49 <- function(d
