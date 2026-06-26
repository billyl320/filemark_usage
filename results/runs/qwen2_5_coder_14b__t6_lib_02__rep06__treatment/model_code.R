# ---- seed.R ----

# Function to generate data
make_data <- function() {
  d <- data.frame(
    x1 = rnorm(100),
    x2 = rnorm(100)
  )
  d$y <- 3 * d$x1 + 2 * d$x2 + rnorm(100, sd = 0.5)
  return(d)
}

# Function to analyze block 1
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

# Function to analyze block 2
analyze_block_2 <- function(d) {
  cor(d$x1, d$y)
}

# ... (other analysis functions remain unchanged)

# Function to analyze block 95
analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Corrected: include both predictors
  summary(m)$r.squared
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged)
res_95 <- analyze_block_95(d)

# Print results for verification
print(res_1)
print(res_2)
# ... (other results remain unchanged)
print(res_95)
