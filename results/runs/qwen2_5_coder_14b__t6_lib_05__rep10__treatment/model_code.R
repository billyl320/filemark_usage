# ---- seed.R ----

library(tidyverse)

make_data <- function() {
  d <- tibble(
    y = rnorm(100, mean = 50, sd = 10),
    x1 = rnorm(100, mean = 20, sd = 5),
    x2 = rnorm(100, mean = 30, sd = 7)
  )
  return(d)
}

# ---- analyze.R ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 2]
  summary(m)
}

# ... (other blocks remain unchanged for brevity)

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 25]
  return(z)
}

# ... (other blocks remain unchanged for brevity)

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 50]
  return(z)
}

# ... (other blocks remain unchanged for brevity)

analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 73]
  return(mu)
}

# ... (other blocks remain unchanged for brevity)

analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 76]
  return(cnt)
}

# ---- driver.R ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged for brevity)

