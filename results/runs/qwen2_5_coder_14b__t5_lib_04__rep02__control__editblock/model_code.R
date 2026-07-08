# ---- function to generate data ----
make_data <- function() {
  set.seed(42)
  n <- 500
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 2)
  
  g <- sample(letters[1:4], n, replace = TRUE)
  d <- data.frame(x1 = x1, x2 = x2, y = y, g = g)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Analysis for block 1
  mu_x1 <- mean(d$x1, na.rm = TRUE)
  sd_x1 <- sd(d$x1, na.rm = TRUE)
  rng_x1 <- range(d$x1, na.rm = TRUE)
  return(list(mu_x1 = mu_x1, sd_x1 = sd_x1, rng_x1 = rng_x1))
}

analyze_block_2 <- function(d) {
  # Analysis for block 2
  mu_y <- mean(d$y, na.rm = TRUE)
  sd_y <- sd(d$y, na.rm = TRUE)
  rng_y <- range(d$y, na.rm = TRUE)
  return(list(mu_y = mu_y, sd_y = sd_y, rng_y = rng_y))
}

analyze_block_3 <- function(d) {
  # Analysis for block 3
  g_counts <- table(d$g)
  return(g_counts)
}

analyze_block_4 <- function(d) {
  # Analysis for block 4
  mu_x2 <- mean(d$x2, na.rm = TRUE)
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  rng_x2 <- range(d$x2, na.rm = TRUE)
  return(list(mu_x2 = mu_x2, sd_x2 = sd_x2, rng_x2 = rng_x2))
}

analyze_block_5 <- function(d) {
  # Analysis for block 5
  g_means <- tapply(d$y, d$g, mean, na.rm = TRUE)
  return(g_means)
}

analyze_block_6 <- function(d) {
  # Analysis for block 6
  z_x1 <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  sdz_x1 <- sd(z_x1, na.rm = TRUE)
  return(list(sdz_x1 = sdz_x1))
}

analyze_block_7 <- function(d) {
  # Analysis for block 7
  z_x2 <- (d$x2 - mean(d$x2, na.rm = TRUE)) / sd(d$x2, na.rm = TRUE)
  sdz_x2 <- sd(z_x2, na.rm = TRUE)
  return(list(sdz_x2 = sdz_x2))
}

analyze_block_8 <- function(d) {
  # Analysis for block 8
  cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  return(cnt_x1_gt_1)
}

analyze_block_9 <- function(d) {
  # Analysis for block 9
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
res_9 <- analyze_block_9(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(summary(res_9))
