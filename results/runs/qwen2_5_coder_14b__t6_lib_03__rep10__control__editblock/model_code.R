# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(c("A", "B"), size = n, replace = TRUE)
  )
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)  # linear relationship with some noise
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  sdz_x1 <- d$x1 / sd_x1
  return(list(mu_x1 = mu_x1, sd_x1 = sd_x1, sdz_x1 = sdz_x1))
}

analyze_block_2 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)

# Print results for verification
print(res_1)
print(res_2)
summary(res_3)
