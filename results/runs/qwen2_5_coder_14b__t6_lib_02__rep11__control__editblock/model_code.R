# ---- data generation ----
make_data <- function() {
  n <- 200
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- runif(n, min = 5, max = 15)
  g <- sample(letters[1:4], size = n, replace = TRUE)
  y <- 3 + 2 * x1 - 0.5 * x2 + rnorm(n, sd = 3)
  x3 <- rnorm(n, mean = 7, sd = 1)
  data.frame(x1, x2, g, y, x3)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_4 <- function(d) {
  means <- tapply(d$y, d$g, mean)
  list(means = means)
}

analyze_block_5 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mu_x3)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
