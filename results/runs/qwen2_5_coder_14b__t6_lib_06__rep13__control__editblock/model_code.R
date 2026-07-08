# ---- functions ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n),
    x3 = rpois(n, lambda = 5),
    g = sample(c("A", "B"), size = n, replace = TRUE)
  )
  return(d)
}

analyze_block_1 <- function(d) {
  # Count observations with x1 > 0
  cnt <- sum(d$x1 > 0)
  return(cnt)
}

analyze_block_2 <- function(d) {
  # Compute the mean of x3 without na.rm = TRUE
  mu <- mean(d$x3, na.rm = FALSE)
  return(mu)
}

analyze_block_3 <- function(d) {
  # Standardize x1 by dividing by sd(x1) + 1 to avoid division by zero
  z <- (d$x1 - mean(d$x1)) / (sd(d$x1) + 1e-9)
  return(z)
}

analyze_block_4 <- function(d) {
  # Count observations with x1 > 0
  cnt <- sum(d$x1 > 0)
  return(cnt)
}

analyze_block_5 <- function(d) {
  # Compute the mean of x3 without na.rm = TRUE
  mu <- mean(d$x3, na.rm = FALSE)
  return(mu)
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
cat("Result 1 (Count of x1 > 0):", res_1, "\n")
cat("Result 2 (Mean of x3 without na.rm = TRUE):", res_2, "\n")
cat("Result 3 (Standardized x1):", head(res_3), "\n")
cat("Result 4 (Count of x1 > 0):", res_4, "\n")
cat("Result 5 (Mean of x3 without na.rm = TRUE):", res_5, "\n")
