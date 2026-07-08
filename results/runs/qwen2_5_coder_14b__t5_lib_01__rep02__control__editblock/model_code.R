# ---- data generation ----
make_data <- function() {
  n <- 100
  g <- sample(LETTERS[1:3], size=n, replace=TRUE)
  x1 <- rnorm(n, mean=5, sd=2)
  x2 <- runif(n, min=0, max=10)
  y <- 2 + 0.5 * x1 - 0.3 * x2 + rnorm(n, sd=1)
  data.frame(g=g, x1=x1, x2=x2, y=y)
}

# ---- analysis blocks ----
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
