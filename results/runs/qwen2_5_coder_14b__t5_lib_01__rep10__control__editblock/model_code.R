# ---- data generation ----
make_data <- function() {
  n <- 500
  x1 <- rnorm(n, mean = 0, sd = 1)
  x2 <- runif(n, min = 0, max = 1)
  g <- sample(c("A", "B", "C"), size = n, replace = TRUE)
  y <- 0.5 * x1 + 2 * x2 + ifelse(g == "A", 1, ifelse(g == "B", 2, 3)) + rnorm(n, mean = 0, sd = 0.5)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_2 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  list(group_means = gm)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_4 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  list(group_means = gm)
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
