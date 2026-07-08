# ---- data generation ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- runif(n)
  g <- sample(letters[1:4], size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_2 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(group_means = gm)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(group_means = gm)
}

# Additional blocks (if needed) can be similarly updated

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification (optional)
print(res_1)
print(res_2)
print(res_3)
print(res_4)
