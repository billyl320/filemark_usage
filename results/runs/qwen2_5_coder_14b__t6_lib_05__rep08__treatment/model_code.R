# ---- data generation ----
make_data <- function() {
  n <- sample(50:100, size = 1)
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n) + 0.5 * (d$x1 + d$x2)
  )
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 2]
  coef(m)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  summary(z)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  summary(z)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 73]
  c(mu = mu)
}

analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 1)               # [block 76]
  c(cnt = cnt)
}

# ... (other analyze_block functions remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other res assignments remain unchanged)
