# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = 5, sd = 2),
    y = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE)
  )
  d$x3[sample(1:n, 10)] <- NA  # Introduce some missing values in x3
  return(d)
}

# Analyze block 1: Count observations with x1 > 1
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# Analyze block 2: Compute group means of y by g (mean, not median)
analyze_block_2 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# Analyze block 3: Include x2 in the linear model (y ~ x1 + x2)
analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# Analyze block 4: Standardize x1 by dividing by sd(x1) (so sdz == 1)
analyze_block_4 <- function(d) {
  z <- scale(d$x1)
  return(z)
}

# Analyze block 5: Compute the mean of x3 with na.rm = TRUE so it is not NA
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
print(res_1)  # Count of observations with x1 > 1
print(res_2)  # Group means of y by g
print(summary(res_3))  # Summary of linear model (y ~ x1 + x2)
print(head(res_4))  # Standardized x1 values
print(res_5)  # Mean of x3 with na.rm = TRUE
