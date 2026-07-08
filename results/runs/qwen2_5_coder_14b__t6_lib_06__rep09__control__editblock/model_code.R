# ---- functions ----
make_data <- function() {
  n <- 100
  data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA, sd = 1),
    g = sample(letters[1:3], n, replace = TRUE)
  )
}

analyze_block_1 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(count = cnt)
}

analyze_block_2 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mu <- mean(d$x3, na.rm = TRUE)
  list(mean = mu)
}

analyze_block_3 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  list(z_scores = z)
}

analyze_block_4 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(count = cnt)
}

analyze_block_5 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mu <- mean(d$x3, na.rm = TRUE)
  list(mean = mu)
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
