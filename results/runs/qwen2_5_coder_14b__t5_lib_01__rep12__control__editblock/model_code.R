# ---- data generation ----
make_data <- function() {
  n <- 500
  g <- sample(letters[1:3], size = n, replace = TRUE)
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- rnorm(n, mean = 5, sd = 1.5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 2)
  
  data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_2 <- function(d) {
  # Compute group means of y by g
  gm <- tapply(d$y, d$g, mean)
  list(group_means = gm)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)

# Print results for verification
print(res_1)
print(res_2)
