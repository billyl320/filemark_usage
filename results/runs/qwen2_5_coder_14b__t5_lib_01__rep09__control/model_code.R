# ---- data generation ----
make_data <- function() {
  n <- 50
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n, min=0, max=1),
    g = sample(c("A", "B", "C"), size=n, replace=TRUE)
  )
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_2 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_4 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)  # Count of observations with x1 > 1
print(res_2)  # Group means of y by g (mean, not median)
print(res_3)  # Count of observations with x1 > 1
print(res_4)  # Group means of y by g (mean, not median)
