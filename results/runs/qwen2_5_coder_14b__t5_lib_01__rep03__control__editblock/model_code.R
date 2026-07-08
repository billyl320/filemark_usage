# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 500
  d <- data.frame(
    x1 = rnorm(n, mean = 10, sd = 3),
    x2 = runif(n, min = 0, max = 20),
    g = sample(c("A", "B"), size = n, replace = TRUE)
  )
  d$y <- with(d, 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5))
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  gm <- tapply(d$y, d$g, mean)
  return(list(count_x1_gt_1 = cnt, group_means_y = gm))
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 1)
  gm <- tapply(d$y, d$g, mean)
  return(list(count_x1_gt_1 = cnt, group_means_y = gm))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)

# Print results for verification
print(res_1)
print(res_2)
