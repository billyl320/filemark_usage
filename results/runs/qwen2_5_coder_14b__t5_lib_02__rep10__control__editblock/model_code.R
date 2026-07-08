# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, n/4)] <- NA
  data.frame(x1, x2, g, y, x3)
}

analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 0)
  list(count = cnt)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mu)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 0)
  list(count = cnt)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, counts = counts)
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
