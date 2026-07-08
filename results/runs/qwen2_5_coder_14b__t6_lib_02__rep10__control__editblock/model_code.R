# ---- data generation ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA, sd = 1), # Introduce some NAs in x3
    g = sample(c("A", "B"), n, replace = TRUE)
  )
  d$x3[sample(1:n, 10)] <- NA # Ensure there are some NAs in x3
  return(d)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_2 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_3 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_4 <- function(d) {
  means <- tapply(d$y, d$g, mean)
  list(means = means)
}

analyze_block_5 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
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
