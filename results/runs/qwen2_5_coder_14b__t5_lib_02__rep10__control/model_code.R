# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:4], n, replace = TRUE)
  x3 <- rnorm(n)
  x3[sample(1:n, n/10)] <- NA  # Introduce some missing values in x3
  data.frame(x1, x2, y, g, x3)
}

analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mean = mu, sd = sdv, range = rng)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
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
