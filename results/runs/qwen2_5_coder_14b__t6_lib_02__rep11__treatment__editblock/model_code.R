# ---- data generation ----
make_data <- function() {
  d <- list(
    x1 = rnorm(100),
    x2 = rnorm(100),
    y = rnorm(100)
  )
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 1]
  return(summary(m))
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 2]
  return(cnt)
}

# ... (remaining blocks follow the same pattern)

analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 95]
  return(summary(m))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (repeat for all blocks)
