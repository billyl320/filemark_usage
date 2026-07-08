# ---- data generation ----
make_data <- function() {
  n <- 500
  x1 <- rnorm(n)
  x2 <- runif(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + ifelse(g == "A", 1, -1) + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Count observations with x1 > 0
  cnt_x1_gt_0 <- sum(d$x1 > 0)
  
  list(cnt_x1_gt_0 = cnt_x1_gt_0)
}

analyze_block_2 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm_y_by_g <- tapply(d$y, d$g, mean)
  
  list(gm_y_by_g = gm_y_by_g)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 0
  cnt_x1_gt_0 <- sum(d$x1 > 0)
  
  list(cnt_x1_gt_0 = cnt_x1_gt_0)
}

analyze_block_4 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm_y_by_g <- tapply(d$y, d$g, mean)
  
  list(gm_y_by_g = gm_y_by_g)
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
