# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  rng_x1 <- range(d$x1)
  list(mu = mu_x1, sd = sd_x1, range = rng_x1)
}

analyze_block_2 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  rng_x2 <- range(d$x2)
  list(mu = mu_x2, sd = sd_x2, range = rng_x2)
}

analyze_block_3 <- function(d) {
  mu_y <- mean(d$y)
  sd_y <- sd(d$y)
  rng_y <- range(d$y)
  list(mu = mu_y, sd = sd_y, range = rng_y)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_5 <- function(d) {
  z_x1 <- scale(d$x1)
  list(z_x1 = z_x1)
}

analyze_block_6 <- function(d) {
  z_x2 <- scale(d$x2)
  list(z_x2 = z_x2)
}

analyze_block_7 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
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

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(summary(res_4))
print(res_5)
print(res_6)
print(res_7)
print(summary(res_8))
