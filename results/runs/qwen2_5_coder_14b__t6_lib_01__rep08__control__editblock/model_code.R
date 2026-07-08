# Function to generate sample data
make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE),
    x3 = c(rnorm(n-10), rep(NA, 10))
  )
  return(d)
}

# Analyze block functions
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count = cnt)
}

analyze_block_61 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(group_means = gm)
}

analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

analyze_block_87 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- driver ----
d <- make_data()

res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_64 <- analyze_block_64(d)
res_87 <- analyze_block_87(d)

# Print results
print(res_60)
print(res_61)
print(summary(res_62))
print(res_64)
print(res_87)
