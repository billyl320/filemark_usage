# ---- functions ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)  # Linear relationship with noise
  return(d)
}

# ---- blocks ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_2 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_3 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_4 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_5 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
