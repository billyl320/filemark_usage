# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    y = rnorm(n),
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE)
  )
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_standardized <- d$x1 / sd(d$x1)
  return(list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1)))
}

analyze_block_2 <- function(d) {
  # Count observations with x1 > 1
  count <- sum(d$x1 > 1, na.rm = TRUE)
  return(list(count_x1_greater_than_1 = count))
}

analyze_block_3 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mean_x3 = mean_x3))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)

print(res_1)
print(res_2)
print(res_3)
