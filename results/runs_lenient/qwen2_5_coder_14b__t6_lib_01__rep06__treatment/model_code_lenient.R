   cnt <- sum(d$x1 > 1)                 # [block 35]
   gm <- tapply(d$y, d$g, mean)       # [block 48]
   m <- lm(y ~ x1 + x2, data = d)      # [block 71]
   z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
   mu <- mean(d$x3, na.rm = TRUE)      # [block 87]
cnt <- sum(d$x1 > 1)                 # [block 35]
gm <- tapply(d$y, d$g, mean)       # [block 48]
m <- lm(y ~ x1 + x2, data = d)      # [block 71]
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
mu <- mean(d$x3, na.rm = TRUE)      # [block 87]
# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 0.5 * x1 + 0.3 * x2 + rnorm(n, mean = 0, sd = 10)
  data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 48]
  list(group_means = gm)
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 71]
  summary(m)
}

analyze_block_79 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
  list(z_scores_x1 = z)
}

analyze_block_87 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 87]
  list(mean_x3 = mu)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_28 <- analyze_block_28(d)
res_71 <- analyze_block_71(d)
res_79 <- analyze_block_79(d)
res_87 <- analyze_block_87(d)

# Print results for verification
print(res_1)
print(res_28)
print(res_71)
print(res_79)
print(res_87)
