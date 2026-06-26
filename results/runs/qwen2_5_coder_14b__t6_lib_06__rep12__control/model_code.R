# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1)
  x3 <- rnorm(n, mean = 8, sd = 3)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 0.5 * x1 + 0.3 * x2 - 0.7 * x3 + rnorm(n, mean = 0, sd = 2)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_2 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_3 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_5 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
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
