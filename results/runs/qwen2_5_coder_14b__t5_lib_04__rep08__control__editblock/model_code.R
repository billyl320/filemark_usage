# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n, mean = 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)),
    g = sample(letters[1:4], n, replace = TRUE)
  )
  d$x1[sample(1:n, 10)] <- NA  # Introduce some missing values in x1
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_3 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean, na.rm = TRUE)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_5 <- function(d) {
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  sdz <- sd(z, na.rm = TRUE)
  mnz <- mean(z, na.rm = TRUE)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_6 <- function(d) {
  z <- (d$x2 - mean(d$x2, na.rm = TRUE)) / sd(d$x2, na.rm = TRUE)
  sdz <- sd(z, na.rm = TRUE)
  mnz <- mean(z, na.rm = TRUE)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_7 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
