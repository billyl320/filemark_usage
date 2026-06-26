# --- data generation ----

make_data <- function(n = 100) {
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 3 + 2 * x1 + 4 * x2 + rnorm(n, sd = 2)
  g <- sample(letters[1:5], n, replace = TRUE)
  x3 <- rnorm(n)
  x3[sample(1:n, size = floor(n/3))] <- NA
  data.frame(x1, x2, y, g, x3)
}

# --- analysis functions ----

analyze_block_1 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_2 <- function(d) {
  z <- scale(d$x1)
  list(mean(z), sd(z))
}

analyze_block_3 <- function(d) {
  z <- scale(d$x1)
  list(mean(z), sd(z))
}

analyze_block_4 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_5 <- function(d) {
  sum(d$x1 > 1)
}
