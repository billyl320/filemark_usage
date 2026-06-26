# ---- functions ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    y = rnorm(n),
    g = sample(letters[1:4], n, replace = TRUE)
  )
  # Introduce some NA values for demonstration
  d$x3[sample(1:n, 10)] <- NA
  return(d)
}

analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt = cnt)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  list(mu = mu)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt = cnt)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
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
