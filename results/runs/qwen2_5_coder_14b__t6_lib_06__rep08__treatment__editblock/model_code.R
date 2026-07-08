# ---- data generation ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  x3 <- rpois(n, lambda = 5) + rnorm(n, mean = 0, sd = 2)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Your code here
}

analyze_block_2 <- function(d) {
  # Your code here
}

analyze_block_3 <- function(d) {
  # Your code here
}

# ... (other analyze_block functions)

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 20]
  list(count = cnt)
}

# ... (other analyze_block functions)

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
  sdv <- sd(d$x3, na.rm = TRUE)
  list(mean = mu, sd = sdv)
}

# ... (other analyze_block functions)

analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 59]
  list(z_scores = z)
}

# ... (other analyze_block functions)

analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 65]
  list(count = cnt)
}

# ... (other analyze_block functions)

analyze_block_92 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
  sdv <- sd(d$x3, na.rm = TRUE)
  list(mean = mu, sd = sdv)
}

# ... (other analyze_block functions)

analyze_block_95 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 95]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other res assignments)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
# ... (print other results)
