# ---- seed.R ----

library(tidyverse)

make_data <- function() {
  d <- tibble(
    x1 = rnorm(100),
    x2 = rnorm(100),
    g = sample(c("A", "B"), 100, replace = TRUE)
  )
  
  # Introduce missing values in x3
  d$x3 <- ifelse(runif(100) < 0.1, NA, rnorm(100))
  
  # Generate y based on a linear model with x1 and x2
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(100)
  
  return(d)
}

# ---- analysis.R ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 2]
  summary(m)
}

# Additional blocks would follow the same pattern with appropriate changes

# ---- driver.R ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)

# Additional results for other blocks would be calculated similarly
