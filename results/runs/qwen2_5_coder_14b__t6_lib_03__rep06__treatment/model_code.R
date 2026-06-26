# ---- library ----
library(dplyr)
library(ggplot2)

# ---- make_data ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
  g <- sample(LETTERS[1:4], n, replace = TRUE)
  d <- data.frame(x1, x2, y, g)
  return(d)
}

# ---- analyze blocks ----
analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  return(z)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_4 <- function(d) {
  ggplot(d, aes(x = x1, y = x2)) + geom_point()
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  range <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, range = range))
}

# ... (continue with other analyze_block functions, applying similar changes)

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 44]
  summary(m)
}

# ... (continue with other analyze_block functions, applying similar changes)

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 89]
  summary(m)
}

# ... (continue with other analyze_block functions, applying similar changes)

analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # [block 95]
  sdv <- sd(d$x3, na.rm = TRUE)
  range <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, range = range))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (continue with other res assignments, applying similar changes)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
# ... (continue with other print statements, applying similar changes)
