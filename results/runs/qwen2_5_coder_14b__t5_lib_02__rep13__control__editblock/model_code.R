# ---- data generation ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- 0.5 * x1 + 0.3 * x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  list(mu = mu)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

# Additional blocks would follow the same pattern as above,
# ensuring that `x1 > 1` is checked and `mean` is used for group means.

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Continue with the rest of the blocks in a similar manner...

