# ---- data generation ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(LETTERS[1:4], size = n, replace = TRUE)
  x3 <- rnorm(n)
  
  # Standardize x1 by dividing by its standard deviation
  x1 <- x1 / sd(x1)
  
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by its standard deviation
  d$x1 <- d$x1 / sd(d$x1)
  
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  
  list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

analyze_block_3 <- function(d) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ... (repeat similar changes for other analyze_block functions)

analyze_block_95 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  
  list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (repeat for other analyze_block functions)
res_95 <- analyze_block_95(d)

# Print results to verify changes
print(res_1)
print(res_2)
print(res_3)
# ... (repeat for other analyze_block functions)
print(res_95)
