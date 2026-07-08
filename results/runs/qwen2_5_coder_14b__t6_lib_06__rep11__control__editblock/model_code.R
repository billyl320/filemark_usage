# Function to generate data (assuming make_data() generates a data frame with columns x1, x2, x3, and g)
make_data <- function() {
  n <- 100
  data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = c(rnorm(n-10), rep(NA, 10)),  # Introduce some NA values in x3 for testing
    g = sample(c("A", "B"), n, replace = TRUE)
  )
}

# Analyze block functions with requested changes

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt = cnt)
}

analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

analyze_block_62 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_63 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)

# Print results
print(res_60)
print(res_61)
print(res_62)
print(res_63)
print(res_64)
