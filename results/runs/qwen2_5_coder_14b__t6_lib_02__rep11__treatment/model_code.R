# ---- data generation ----

make_data <- function() {
  # generate a dataset with 100 observations and three variables: x1, x2, y
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  # generate response variable y based on linear combination of predictors
  d$y <- with(d, 1 + 2 * x1 + 3 * x2 + rnorm(n))
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # fit a simple linear regression model using both predictors
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  # calculate the mean of y for each group in g
  gm <- tapply(d$y, d$g, mean)              # [block 2]
  return(gm)
}

# ... (other functions remain unchanged)

analyze_block_61 <- function(d) {
  # calculate the mean of x3, handling missing values
  mu <- mean(d$x3, na.rm = TRUE)            # [block 61]
  return(mu)
}

# ... (remaining functions remain unchanged)

# ---- driver ----

set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other results remain unchanged)
res_95 <- analyze_block_95(d)

# Print the results for verification
print(res_1)
print(res_2)
# ... (other prints remain unchanged)
print(res_95)
