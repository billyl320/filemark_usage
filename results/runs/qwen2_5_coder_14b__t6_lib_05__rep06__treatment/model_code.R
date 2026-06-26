# ---- library ----
library(dplyr)
library(tidyr)

# ---- make_data ----
make_data <- function() {
  d <- tibble(
    x1 = rnorm(100),
    x2 = rnorm(100),
    y = x1 + x2 + rnorm(100, sd = 0.5)
  )
  return(d)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 1]
  summary(m)
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  return(z)
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 73]
  return(mu)
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 76]
  return(cnt)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
