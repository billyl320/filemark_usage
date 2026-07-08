# ---- data generation ----

make_data <- function() {
  n <- 100
  g <- sample(letters[1:3], size = n, replace = TRUE)
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 0.5 * x1 + 0.3 * x2 + 10 + rnorm(n, sd = 5)
  
  data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

analyze_block_3 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_4 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_5 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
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
