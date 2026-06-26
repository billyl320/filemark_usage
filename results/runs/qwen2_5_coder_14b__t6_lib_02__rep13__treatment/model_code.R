# ---- seed.R ----

# Function to generate data
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# Function to analyze the data
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 2]
  list(count = cnt)
}

# Additional functions for blocks 3 to 95
# (omitted for brevity, but follow the same pattern as above)

# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# Additional results for blocks 3 to 95
# (omitted for brevity, but follow the same pattern as above)

# Print results
print(res_1)
print(res_2)
# Additional print statements for results 3 to 95
# (omitted for brevity, but follow the same pattern as above)
