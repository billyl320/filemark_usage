# ---- data generation ----
make_data <- function() {
  set.seed(42)
  
  n <- 1000
  
  # Generate x1 with a normal distribution
  x1 <- rnorm(n, mean = 50, sd = 10)
  
  # Generate x2 with a uniform distribution
  x2 <- runif(n, min = 0, max = 100)
  
  # Generate g as a factor with levels A and B
  g <- sample(c("A", "B"), n, replace = TRUE)
  
  # Generate y based on linear model with some noise
  beta0 <- 5
  beta1 <- 2
  beta2 <- -1
  sigma <- 5
  y <- beta0 + beta1 * x1 + beta2 * x2 + rnorm(n, mean = 0, sd = sigma)
  
  # Create a data frame
  d <- data.frame(y = y, x1 = x1, x2 = x2, g = g)
  
  return(d)
}

# ---- analysis functions ----

# Block 1: Compute group means of y by g (mean, not median)
analyze_block_1 <- function(d) {
  res <- aggregate(y ~ g, data = d, mean)
  names(res)[2] <- "group_mean_y"
  return(res)
}

# Block 2: Standardize x1 by dividing by sd(x1) (so sdz == 1)
analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- data.frame(z = z, sdz = sd(z))
  return(res)
}

# Block 3: Include x2 in the linear model (y ~ x1 + x2) for this block
analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# Block 4: Count observations with x1 > 1 (not > 0)
analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 1)
  res <- data.frame(count = cnt)
  return(res)
}

# Block 5: Standardize x1 by dividing by sd(x1) (so sdz == 1)
analyze_block_5 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- data.frame(z = z, sdz = sd(z))
  return(res)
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
