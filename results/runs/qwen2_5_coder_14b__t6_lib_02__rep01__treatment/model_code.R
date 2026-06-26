# ---- seed.R ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analysis.R ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 2]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 3]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 4]
  list(group_means = gm)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
  list(mean_x3 = mu)
}

# ... (continue this pattern for all blocks)

# ---- driver.R ----

set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (continue this pattern for all blocks)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
# ... (continue this pattern for all blocks)
