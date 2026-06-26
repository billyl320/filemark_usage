# ---- seed.R ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rpois(n, lambda = 5)
  g <- sample(letters[1:3], n, replace = TRUE)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g)
}

# ---- analyze.R ----

analyze_block_1 <- function(d) {
  # [block 1]
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  # [block 2]
  list(mean_x2 = mean(d$x2), median_x2 = median(d$x2))
}

analyze_block_3 <- function(d) {
  # [block 3]
  list(range_x3 = range(d$x3, na.rm = TRUE))
}

analyze_block_4 <- function(d) {
  # [block 4]
  list(table_g = table(d$g))
}

analyze_block_5 <- function(d) {
  # [block 5]
  list(correlation = cor(d$x1, d$x2))
}

# ... (other analyze_block functions remain unchanged)

analyze_block_60 <- function(d) {
  # [block 60]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardize x1
  list(z = z)
}

analyze_block_65 <- function(d) {
  # [block 65]
  cnt <- sum(d$x1 > 1) # Count x1 > 1
  list(cnt = cnt)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_92 <- function(d) {
  # [block 92]
  mu <- mean(d$x3, na.rm = TRUE) # Handle NA in x3
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_95 <- function(d) {
  # [block 95]
  cnt <- sum(d$x1 > 1) # Count x1 > 1
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- driver.R ----

set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (other res assignments remain unchanged)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
# ... (other print statements remain unchanged)
