# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  x3 <- rnorm(n, mean = 7, sd = 2.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 0.5 * x1 + 0.3 * x2 - 0.2 * x3 + as.numeric(g) + rnorm(n, mean = 0, sd = 1)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_2 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_3 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- (d$x1 - mean(d$x1)) / sd_x1
  list(sdz = sd(z))
}

analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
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

# Print results for verification
print(res_1)  # Count of x1 > 1
print(res_2)  # Mean of x3 with na.rm = TRUE
print(res_3)  # Standard deviation of standardized x1 (should be 1)
print(res_4)  # Count of x1 > 1
print(res_5)  # Mean of x3 with na.rm = TRUE
