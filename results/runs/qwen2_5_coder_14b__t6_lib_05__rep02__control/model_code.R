# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = 50, sd = 10)
  )
  d$y <- 2 + 3 * d$x1 + 4 * d$x2 + rnorm(n, sd = 2)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_2 <- function(d) {
  z_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
  list(z_x1 = z_x1)
}

analyze_block_3 <- function(d) {
  z_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
  list(z_x1 = z_x1)
}

analyze_block_4 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_5 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt = cnt)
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
