<<<<<<< make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  data.frame(y, x1, x2, x3, x4, g)
}

analyze_block_25 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_30 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 30]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_35 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 35]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_40 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 40]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_45 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 45]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_50 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 50]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_55 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 55]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_5 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 5]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_10 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 10]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 15]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 20]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_25 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 25]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_30 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 30]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
