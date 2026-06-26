# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- runif(n, min = 0, max = 10)
  x3 <- sample(c(NA, rnorm(n)), size = n, replace = TRUE)
  y <- 2 + 3 * x1 - 1.5 * x2 + rnorm(n, sd = 2)
  g <- sample(letters[1:4], size = n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_2 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_3 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_4 <- function(d) {
  list(gm_y_by_g = tapply(d$y, d$g, mean))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
