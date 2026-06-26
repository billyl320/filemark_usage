# ---- data generation ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n) # Linear relationship with noise
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- scale(d$x1)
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
  z <- scale(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# Additional blocks can be updated similarly if needed

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
