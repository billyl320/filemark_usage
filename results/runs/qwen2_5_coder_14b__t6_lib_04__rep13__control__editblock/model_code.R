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
  sigma <- 10
  
  y <- beta0 + beta1 * x1 + beta2 * x2 + rnorm(n, mean = 0, sd = sigma)
  
  # Create a data frame with the generated variables
  d <- data.frame(x1 = x1, x2 = x2, g = g, y = y)
  
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Compute group means of y by g (mean, not median)
  group_means <- tapply(d$y, d$g, mean)
  return(group_means)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z_x1 <- scale(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  return(list(sdz = sdz, mnz = mnz))
}

analyze_block_3 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_4 <- function(d) {
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1)
  return(count_x1_gt_1)
}

analyze_block_5 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z_x1 <- scale(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  return(list(sdz = sdz, mnz = mnz))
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
print("Group Means of y by g:")
print(res_1)

print("Standardized x1 (sdz == 1):")
print(res_2)

print("Linear Model Summary (y ~ x1 + x2):")
print(summary(res_3))

print("Count of observations with x1 > 1:")
print(res_4)

print("Standardized x1 (sdz == 1) again:")
print(res_5)
