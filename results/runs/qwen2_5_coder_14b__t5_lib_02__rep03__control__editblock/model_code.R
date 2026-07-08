# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- runif(n, min = 0, max = 10)
  g <- sample(c("A", "B", "C"), size = n, replace = TRUE)
  y <- 3 * x1 + 2 * x2 + rnorm(n, mean = 0, sd = 1)
  x3 <- rnorm(n, mean = 5, sd = 2)
  x3[sample(1:n, size = 10)] <- NA  # Introduce some missing values in x3
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mu)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(group_means_y_by_g = gm)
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
