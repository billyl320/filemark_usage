# Original line
mu <- mean(d$x3)                     # [block 5]

# Updated line
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
# Original line
mu <- mean(d$x3)                     # [block 25]

# Updated line
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
# Original line
cnt <- sum(d$x1 > 0)                 # [block 38]

# Updated line
cnt <- sum(d$x1 > 1)                 # [block 38]
# Original line
cnt <- sum(d$x1 > 0)                 # [block 53]

# Updated line
cnt <- sum(d$x1 > 1)                 # [block 53]
# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- runif(n, min = 0, max = 10)
  x3 <- rpois(n, lambda = 3)
  
  # Introduce some NA values in x3
  x3[sample(1:n, size = 10)] <- NA
  
  y <- 2 * x1 + 3 * x2 - 4 * x3 + rnorm(n, mean = 0, sd = 1)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Analysis for block 1
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  # Analysis for block 2
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  # Analysis for block 3
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
  # Analysis for block 4
  list(cor_x1_y = cor(d$x1, d$y))
}

analyze_block_5 <- function(d) {
  # Analysis for block 5
  mu <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mu)
}

# ... (similar updates for other blocks as needed)

analyze_block_25 <- function(d) {
  # Analysis for block 25
  mu <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mu)
}

# ... (similar updates for other blocks as needed)

analyze_block_38 <- function(d) {
  # Analysis for block 38
  cnt <- sum(d$x1 > 1)
  list(count_x1_gt_1 = cnt)
}

# ... (similar updates for other blocks as needed)

analyze_block_53 <- function(d) {
  # Analysis for block 53
  cnt <- sum(d$x1 > 1)
  list(count_x1_gt_1 = cnt)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (similar updates for other blocks as needed)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
# ... (similar updates for other blocks as needed)
