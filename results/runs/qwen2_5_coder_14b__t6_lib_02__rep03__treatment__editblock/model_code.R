# ---- seed.R ----

set.seed(42)

# Function to make data
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE)
  )
  d$y <- 1 + 2 * d$x1 + 3 * d$x2 + rnorm(n)
  return(d)
}

# Analyze block functions
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 2]
  list(count = cnt)
}

# ... (similar changes for other blocks)

analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 95]
  summary(m)
}

# ---- driver ----
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (similar for other blocks)
res_95 <- analyze_block_95(d)

# Print results
print(res_1)
print(res_2)
# ... (similar for other blocks)
print(res_95)
