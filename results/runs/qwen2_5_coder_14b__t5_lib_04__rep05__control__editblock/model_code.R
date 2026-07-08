# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + 5 + rnorm(n, sd = 10)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_standardized <- d$x1 / sd(d$x1)
  
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1), mean_x1_standardized = mean(d$x1_standardized))
}

analyze_block_2 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  list(coefficients = coef(m), summary = summary(m))
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1
  count_x1_greater_than_1 <- sum(d$x1 > 1)
  
  list(count_x1_greater_than_1 = count_x1_greater_than_1)
}

analyze_block_4 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  list(coefficients = coef(m), summary = summary(m))
}

# ---- driver ----
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
