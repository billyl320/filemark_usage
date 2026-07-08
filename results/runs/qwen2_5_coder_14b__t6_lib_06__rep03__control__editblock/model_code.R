# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = NA, sd = 1)  # Introduce some NAs in x3 for demonstration
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 0.5 * x1 + 0.3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt = cnt)
}

analyze_block_2 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_3 <- function(d) {
  sd_x1 <- sd(d$x1, na.rm = TRUE)
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd_x1
  sdz <- sd(z, na.rm = TRUE)
  list(sdz = sdz)
}

analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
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
print(res_1)  # Count of observations with x1 > 1
print(res_2)  # Mean of x3 with na.rm = TRUE
print(res_3)  # Standard deviation of standardized x1 (should be close to 1)
print(res_4)  # Count of observations with x1 > 1
print(res_5)  # Mean of x3 with na.rm = TRUE
