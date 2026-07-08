# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- tibble(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE)
  )
  d$y <- 1 + 2 * d$x1 + 3 * d$x2 + rnorm(n)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  return(z)
}

analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # [block 3]
  return(mu)
}

# ... (other analyze_block functions remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other res assignments remain unchanged)
