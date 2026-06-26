# ---- seed.R ----

make_data <- function() {
  n <- sample(50:100, size = 1)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(y = y, x1 = x1, x2 = x2)
}

# ---- analyze_block_1.R ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

# ---- analyze_block_2.R ----
analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 25]
  list(z = z)
}

# ---- analyze_block_3.R ----
analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)          # [block 73]
  list(mu = mu)
}

# ---- analyze_block_4.R ----
analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 76]
  list(cnt = cnt)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
