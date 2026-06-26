# ---- seed.R ----

make_data <- function() {
  d <- data.frame(
    x1 = rnorm(100),
    x2 = rnorm(100),
    y = rnorm(100)
  )
  return(d)
}

# ---- analyze.R ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 3]
  summary(m)
}

# Additional functions for blocks 4 to 55 are omitted for brevity.
# They follow the same pattern as above with appropriate changes.

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- driver.R ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# Additional calls for blocks 4 to 55 are omitted for brevity.
res_48 <- analyze_block_48(d)
res_50 <- analyze_block_50(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
# Additional prints for blocks 4 to 55 are omitted for brevity.
print(res_48)
print(res_50)
