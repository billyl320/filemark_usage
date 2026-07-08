# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE),
    y = rnorm(n)
  )
  # Introduce some missing values in x3 for demonstration
  d$x3 <- ifelse(runif(n) < 0.1, NA, rnorm(n))
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(list(z = z))
}

analyze_block_2 <- function(d) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  return(list(coefficients = coef(m)))
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  return(list(count = cnt))
}

analyze_block_4 <- function(d) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  return(list(coefficients = coef(m)))
}

# Add more blocks as needed...

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1$z[1:10])  # First 10 standardized x1 values
print(res_2$coefficients)  # Coefficients of the linear model
print(res_3$count)  # Count of observations with x1 > 1
print(res_4$coefficients)  # Coefficients of the linear model

# Add more results as needed...
