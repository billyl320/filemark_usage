# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n)
  )
  # Introduce some missing values in x3 for demonstration
  d$x3 <- ifelse(runif(n) < 0.1, NA, rnorm(n))
  return(d)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean = mean(z), sd = sd(z))
}

analyze_block_2 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(group_means = gm, group_counts = counts)
}

analyze_block_3 <- function(d) {
  # Standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean = mean(z), sd = sd(z))
}

analyze_block_4 <- function(d) {
  # Two-predictor linear model with x2 included
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_5 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

# Additional blocks can be similarly updated based on the above changes

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Additional results can be collected similarly
