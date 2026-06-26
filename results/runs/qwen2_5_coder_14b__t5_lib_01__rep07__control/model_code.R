# ---- data generation ----
make_data <- function() {
  n <- 50
  x1 <- rnorm(n)
  x2 <- runif(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(x1, x2, g, y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Count observations with x1 > 0
  cnt <- sum(d$x1 > 0)
  list(cnt = cnt)
}

analyze_block_2 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 0
  cnt <- sum(d$x1 > 0)
  list(cnt = cnt)
}

analyze_block_4 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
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
