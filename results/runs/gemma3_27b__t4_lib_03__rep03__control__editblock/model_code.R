```r
# Analysis library: marketing funnel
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
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 1]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_2 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 2]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_3 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 3]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_4 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 4]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_5 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_6 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)       # [block 6]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_7 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 7]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_8 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 8]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_9 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)            # [block 9]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_10 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 10]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_11 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 11]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_12 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 12]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_13 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 13]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_14 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_15 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 15]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_16 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 16]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_17 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 17]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_18 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 18]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.
# Driver
set.seed(123)
# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores
