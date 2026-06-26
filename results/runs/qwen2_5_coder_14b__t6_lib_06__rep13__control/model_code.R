# ---- functions ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n),
    x3 = rnorm(n, mean = 5, sd = 2),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  return(d)
}

analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 0)
  return(cnt)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

analyze_block_3 <- function(d) {
  sdz <- sd(d$x1, na.rm = TRUE)
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sdz
  return(z)
}

analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 0)
  return(cnt)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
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
cat("Result 2 (Mean of x3 with na.rm = TRUE):", res_2, "\n")
cat("Result 3 (Standardized x1):", paste(head(res_3), collapse = ", "), "\n")
cat("Result 4 (Count of x1 > 0):", res_4, "\n")
cat("Result 5 (Mean of x3 with na.rm = TRUE):", res_5, "\n")
