# ---- functions ----

make_data <- function() {
  # Generate some sample data
  n <- 100
  d <- data.frame(
    x1 = rnorm(n, mean = 5, sd = 2),
    x2 = rnorm(n, mean = 10, sd = 3),
    x3 = rnorm(n, mean = 15, sd = 4),
    g = sample(c("A", "B", "C"), n, replace = TRUE)
  )
  
  # Introduce some NA values in x3
  d$x3[sample(1:n, 10)] <- NA
  
  return(d)
}

analyze_block_1 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_2 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mu <- mean(d$x3, na.rm = TRUE)
  list(mean = mu)
}

analyze_block_3 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
