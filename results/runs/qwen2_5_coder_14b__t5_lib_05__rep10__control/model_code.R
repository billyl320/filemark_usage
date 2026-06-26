# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  
  # Generate x1, x2, and g
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  
  # Generate y based on a linear model with interaction
  beta0 <- 10
  beta1 <- 0.5
  beta2 <- -0.3
  beta3 <- 2
  epsilon <- rnorm(n, mean = 0, sd = 5)
  y <- beta0 + beta1 * x1 + beta2 * x2 + beta3 * (x1 * g == "B") + epsilon
  
  # Introduce missing values in x3
  x3 <- rnorm(n, mean = 40, sd = 8)
  x3[sample(1:n, size = n/10)] <- NA
  
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Summary statistics for y
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_2 <- function(d) {
  # Summary statistics for x1
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_3 <- function(d) {
  # Summary statistics for x2
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_4 <- function(d) {
  # Summary statistics for g
  table(g = d$g)
}

analyze_block_5 <- function(d) {
  # Summary statistics for x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_6 <- function(d) {
  # Linear model y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_7 <- function(d) {
  # Linear model y ~ x1 + x2 with interaction g
  m <- lm(y ~ x1 * x2 + g, data = d)
  summary(m)
}

analyze_block_8 <- function(d) {
  # Standardize x1 and compute mean of standardized x1
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_9 <- function(d) {
  # Standardize x2 and compute mean of standardized x2
  z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(mean_z_x2 = mean(z_x2), sd_z_x2 = sd(z_x2))
}

analyze_block_10 <- function(d) {
  # Standardize x3 and compute mean of standardized x3 with na.rm = TRUE
  z_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  list(mean_z_x3 = mean(z_x3, na.rm = TRUE), sd_z_x3 = sd(z_x3, na.rm = TRUE))
}

# Additional blocks can be added similarly

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
