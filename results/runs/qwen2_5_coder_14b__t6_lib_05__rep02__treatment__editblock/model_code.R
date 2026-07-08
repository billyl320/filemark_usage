# ---- make_data.R ----

make_data <- function() {
  n <- sample(50:100, size = 1)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- x1 + x2 + rnorm(n)
  
  data.frame(y = y, x1 = x1, x2 = x2)
}

# ---- analyze.R ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 2]
  summary(m)
}

# ... (similar changes for other blocks)

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  list(z = z)
}

# ... (similar changes for other blocks)

analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)    # [block 73]
  list(mu = mu)
}

analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 1)              # [block 76]
  list(cnt = cnt)
}

# ... (similar changes for other blocks)

# ---- driver.R ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (similar calls for other blocks)
