# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- runif(n, min = 0, max = 10)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 2]
  list(count = cnt)
}

# ... (other analyze_block functions remain the same for brevity)

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 39]
  list(count = cnt)
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 47]
  list(group_means = gm)
}

# ... (other analyze_block functions remain the same for brevity)

analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 61]
  list(mean_x3 = mu)
}

# ... (other analyze_block functions remain the same for brevity)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other res assignments remain the same for brevity)
res_61 <- analyze_block_61(d)
# ... (other res assignments remain the same for brevity)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
# ... (print other results as needed)
