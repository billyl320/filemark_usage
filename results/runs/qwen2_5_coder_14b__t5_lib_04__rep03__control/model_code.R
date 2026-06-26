# ---- data generation ----

make_data <- function(n = 100) {
  set.seed(42)
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE)
  )
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_2 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2).
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1.
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_4 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2).
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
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
