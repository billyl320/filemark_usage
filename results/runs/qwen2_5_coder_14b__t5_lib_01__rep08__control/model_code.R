# ---- data generation ----
make_data <- function() {
  n <- 1000
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n, min = 0, max = 10),
    y = rpois(n, lambda = 5),
    g = sample(letters[1:4], size = n, replace = TRUE)
  )
  return(d)
}

# ---- analysis blocks ----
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

# Add more blocks as needed...

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Continue with other blocks if necessary

print(res_1)  # Count of observations with x1 > 1
print(res_2)  # Group means of y by g
print(res_3)  # Count of observations with x1 > 1
print(res_4)  # Group means of y by g
