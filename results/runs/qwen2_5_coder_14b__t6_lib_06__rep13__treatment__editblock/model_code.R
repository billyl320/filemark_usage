# ---- data generation ----
make_data <- function() {
  n <- sample(100:200, size = 1)
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  x3 <- rexp(n, rate = 0.1)
  g <- sample(letters[1:4], size = n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(min_x2 = min(d$x2), max_x2 = max(d$x2))
}

# ... (other analyze_block functions remain unchanged)

analyze_block_95 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 95]
  prop <- cnt / nrow(d)
  list(count_x1_gt_1 = cnt, proportion_x1_gt_1 = prop)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other res assignments remain unchanged)
res_95 <- analyze_block_95(d)

# Output results for verification
print(res_1)
print(res_2)
# ... (print other results as needed)
print(res_95)
