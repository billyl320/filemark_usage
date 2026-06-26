# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n),
    y = 3 + 2 * d$x1 - 1.5 * d$x2 + rnorm(n, sd = 0.5)
  )
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  mu_x2 <- mean(d$x2)
  mu_y <- mean(d$y)
  return(list(mu_x1 = mu_x1, mu_x2 = mu_x2, mu_y = mu_y))
}

analyze_block_2 <- function(d) {
  sd_x1 <- sd(d$x1)
  sd_x2 <- sd(d$x2)
  sd_y <- sd(d$y)
  return(list(sd_x1 = sd_x1, sd_x2 = sd_x2, sd_y = sd_y))
}

analyze_block_3 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  cor_x2y <- cor(d$x2, d$y)
  return(list(cor_xy = cor_xy, cor_x2y = cor_x2y))
}

analyze_block_4 <- function(d) {
  summary_stats <- summary(lm(y ~ x1 + x2, data = d))
  return(summary_stats)
}

analyze_block_5 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_6 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  summary_stats <- summary(lm(y ~ z_x1 + x2, data = d))
  return(summary_stats)
}

# Additional blocks can be similarly updated as needed...

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)

# Additional results can be similarly captured as needed...

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
