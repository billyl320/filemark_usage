# ---- libraries ----

library(dplyr)
library(tidyr)

# ---- data generation ----
make_data <- function() {
  set.seed(42)
  
  n <- 1000
  
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  g <- sample(c("A", "B", "C"), size = n, replace = TRUE, prob = c(0.4, 0.3, 0.3))
  
  # Generating y based on x1 and x2 with some noise
  y <- 2 * x1 + 1.5 * x2 + rnorm(n, mean = 0, sd = 10)
  
  data.frame(x1, x2, g, y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Compute group means of y by g
  d %>%
    group_by(g) %>%
    summarise(mean_y = mean(y))
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  sd_x1 <- sd(d$x1)
  z <- (d$x1 - mean(d$x1)) / sd_x1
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
  # Standardize x1 by dividing by sd(x1)
  sd_x1 <- sd(d$x1)
  z <- (d$x1 - mean(d$x1)) / sd_x1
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
