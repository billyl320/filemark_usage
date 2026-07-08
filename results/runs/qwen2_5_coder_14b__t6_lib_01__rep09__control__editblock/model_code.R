# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  g <- sample(letters[1:3], size = n, replace = TRUE)
  y <- 0.5 * x1 + 0.3 * x2 + rnorm(n, mean = 0, sd = 1)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_61 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_62 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_64 <- analyze_block_64(d)

# Print results for verification
print(res_60)
print(res_61)
print(res_62)
print(res_64)
