# ---- make_data ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, size = 10)] <- NA  # Introduce some missing values in x3
  data.frame(x1, x2, g, y, x3)
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- analyze_block_64 ----
analyze_block_64 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

# ---- analyze_block_65 ----
analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

# ---- analyze_block_62 ----
analyze_block_62 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  gm
}

# ---- analyze_block_61 ----
analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  mu
}
