# ---- data generation ----
make_data <- function() {
  n <- sample(50:200, size = 1)
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- rnorm(n, mean = 5, sd = 3)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  g <- sample(letters[1:4], size = n, replace = TRUE)
  x3 <- rnorm(n, mean = 7, sd = 4)
  data.frame(x1, x2, y, g, x3)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_zx1 = mean(z_x1), sd_zx1 = sd(z_x1))
}

analyze_block_2 <- function(d) {
  # Linear model with x1 and x2
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_4 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_zx1 = mean(z_x1), sd_zx1 = sd(z_x1))
}

analyze_block_5 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

# ... continue this pattern for all blocks ...

analyze_block_95 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_zx1 = mean(z_x1), sd_zx1 = sd(z_x1))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... continue this pattern for all blocks ...
res_95 <- analyze_block_95(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
# ... continue this pattern for all blocks ...
print(res_95)
