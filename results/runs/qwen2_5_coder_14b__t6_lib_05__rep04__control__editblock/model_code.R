# ---- data generation ----
make_data <- function() {
  n <- 1000
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  d$y <- with(d, 2 * x1 + 3 * x2 + rnorm(n))
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Block 1: Compute the mean of x1
  list(mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  # Block 2: Compute the standard deviation of x1
  list(sd_x1 = sd(d$x1))
}

analyze_block_3 <- function(d) {
  # Block 3: Compute the correlation between x1 and y
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
  # Block 4: Fit a linear model with x1 and x2 predicting y
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_5 <- function(d) {
  # Block 5: Standardize x1 by dividing by sd(x1)
  z_x1 <- scale(d$x1)
  list(sdz_x1 = sd(z_x1))
}

# ... (other blocks remain unchanged)

analyze_block_95 <- function(d) {
  # Block 95: Count observations with x1 > 1
  list(count_x1_gt_1 = sum(d$x1 > 1, na.rm = TRUE))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# ... (other results remain unchanged)

res_95 <- analyze_block_95(d)
