# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- runif(n, min = 0, max = 10)
  y <- 3 * x1 + 2 * x2 + rnorm(n, mean = 0, sd = 1)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  x3 <- rnorm(n, mean = 7, sd = 3)
  x3[sample(1:n, size = floor(0.2 * n))] <- NA  # Introduce some missing values
  data.frame(x1, x2, y, g, x3)
}

analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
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
