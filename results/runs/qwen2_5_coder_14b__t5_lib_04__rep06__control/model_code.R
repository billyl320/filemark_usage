# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  
  d <- data.frame(x1 = x1, x2 = x2, y = y)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  range_x1 <- range(d$x1)
  list(mu = mu_x1, sd = sd_x1, range = range_x1)
}

analyze_block_2 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  range_x2 <- range(d$x2)
  list(mu = mu_x2, sd = sd_x2, range = range_x2)
}

analyze_block_3 <- function(d) {
  mu_y <- mean(d$y)
  sd_y <- sd(d$y)
  range_y <- range(d$y)
  list(mu = mu_y, sd = sd_y, range = range_y)
}

analyze_block_4 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  cor_x2y <- cor(d$x2, d$y)
  list(cor_x1y = cor_xy, cor_x2y = cor_x2y)
}

analyze_block_5 <- function(d) {
  summary_stats <- summary(d)
  summary_stats
}

analyze_block_6 <- function(d) {
  z_x1 <- scale(d$x1)
  sdz_x1 <- sd(z_x1)
  list(sdz = sdz_x1, z_scores = z_x1)
}

analyze_block_7 <- function(d) {
  z_x2 <- scale(d$x2)
  sdz_x2 <- sd(z_x2)
  list(sdz = sdz_x2, z_scores = z_x2)
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_9 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(count = cnt_x1_gt_1)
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

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
