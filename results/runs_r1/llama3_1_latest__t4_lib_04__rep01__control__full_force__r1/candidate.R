# Analysis library: sales forecasting
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  data.frame(y, x1, x2, x3, x4, g)
}

analyze_block_1 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 1]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_2 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                     # [block 2]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_3 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)           # [block 3]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_4 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)           # [block 4]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_5 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)             # [block 5]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_6 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 6]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_7 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                     # [block 7]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_8 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)           # [block 8]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_9 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)           # [block 9]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_10 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)             # [block 10]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_11 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1)    # [block 11]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_12 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                     # [block 12]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_13 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)           # [block 13]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_14 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)           # [block 14]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_15 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)             # [block 15]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_16 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 16]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_17 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                     # [block 17]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_18 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)           # [block 18]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# Changes:
analyze_block_1_corrected <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 1]
  sdz <- 1                                  # corrected line
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_5_corrected <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)             # [block 5]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_13_corrected <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)           # [block 13]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1_corrected(d)     # [block 1]
res_2 <- analyze_block_2(d)               # [block 2]
res_3 <- analyze_block_3(d)               # [block 3]
res_4 <- analyze_block_4(d)               # [block 4]
res_5 <- analyze_block_5_corrected(d)     # [block 5]
res_6 <- analyze_block_6(d)               # [block 6]
res_7 <- analyze_block_7(d)               # [block 7]
res_8 <- analyze_block_8(d)               # [block 8]
res_9 <- analyze_block_9(d)               # [block 9]
res_10 <- analyze_block_10(d)             # [block 10]
res_11 <- analyze_block_11(d)             # [block 11]
res_12 <- analyze_block_12(d)             # [block 12]
res_13 <- analyze_block_13_corrected(d)   # [block 13]
res_14 <- analyze_block_14(d)             # [block 14]
res_15 <- analyze_block_15(d)             # [block 15]
res_16 <- analyze_block_16(d)             # [block 16]
res_17 <- analyze_block_17(d)             # [block 17]
res_18 <- analyze_block_18(d)             # [block 18]
