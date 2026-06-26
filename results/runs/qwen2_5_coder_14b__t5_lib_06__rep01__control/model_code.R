# --- data generation ----

make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# --- analysis blocks ----

analyze_block_1 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_2 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_3 <- function(d) {
  tapply(d$y, d$g, mean, na.rm = TRUE)
}

analyze_block_4 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
