# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA, sd = 1), # Introduce some missing values in x3
    g = sample(letters[1:3], n, replace = TRUE)
  )
  d$y <- 0.5 * d$x1 + 0.3 * d$x2 + rnorm(n)
  return(d)
}

# ---- analysis functions ----

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt = cnt)
}

analyze_block_61 <- function(d) {
  gm <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(gm = gm)
}

analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  list(sdz = sd(z, na.rm = TRUE), mnz = mean(z, na.rm = TRUE))
}

analyze_block_67 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- driver ----
set.seed(42)
d <- make_data()

res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_64 <- analyze_block_64(d)
res_67 <- analyze_block_67(d)

# Print results
print(res_60)
print(res_61)
print(summary(res_62))
print(res_64)
print(res_67)
