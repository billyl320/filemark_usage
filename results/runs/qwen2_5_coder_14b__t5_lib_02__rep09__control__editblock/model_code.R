# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 500
  x1 <- rnorm(n, mean = 1, sd = 1)
  x2 <- rnorm(n, mean = 2, sd = 1)
  g <- sample(c("A", "B"), n, replace = TRUE)
  y <- 3 + 2 * x1 + 0.5 * x2 + rnorm(n, sd = 2)
  x3 <- rnorm(n, mean = 3, sd = 1)
  x3[sample(1:n, size = 50)] <- NA  # Introduce some missing values in x3
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y, x3 = x3)
}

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
