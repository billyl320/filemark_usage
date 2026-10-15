```r
<<<<<<< analyze_block_3
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_73

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_73

<<<<<<< analyze_block_77
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 77]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_77

<<<<<<< analyze_block_3
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_3

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_1

<<<<<<< analyze_block_7
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_7

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_73

<<<<<<< analyze_block_77
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 77]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_77

<<<<<<< analyze_block_3
analyze_block_3 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 1]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_3

<<<<<<< analyze_block_26
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 26]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_26

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_73

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< analyze_block_7
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_7

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_73

<<<<<<< analyze_block_77
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 77]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_77

<<<<<<< analyze_block_3
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_3

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< analyze_block_7
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_7

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_73

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< analyze_block_7
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_7

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_73

<<<<<<< analyze_block_77
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 77]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_77

<<<<<<< analyze_block_3
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_3

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< analyze_block_7
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_7

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_73

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< analyze_block_7
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_7

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_73

<<<<<<< analyze_block_77
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 77]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_77

<<<<<<< analyze_block_3
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_3

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< analyze_block_7
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_7

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_73

<<<<<<< analyze_block_77
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 77]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_77

<<<<<<< analyze_block_3
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_3

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< analyze_block_7
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_7

<<<<<<< analyze_block_25
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
# standardize x1 to unit standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> analyze_block_25

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_51

<<<<<<< analyze_block_73
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_73

<<<<<<< analyze_block_77
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 77]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_77

<<<<<<< analyze_block_3
analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> analyze_block_3

<<<<<<< analyze_block_1
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1
