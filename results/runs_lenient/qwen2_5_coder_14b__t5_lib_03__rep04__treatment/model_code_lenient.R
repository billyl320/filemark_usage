analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
analyze_block_25 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 25]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 38]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
analyze_block_53 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 53]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
# ---- data generation ----

make_data <- function() {
  n <- sample(20:50, size = 1)
  x1 <- rnorm(n, mean = 10, sd = 3)
  x2 <- runif(n, min = 0, max = 100)
  x3 <- rpois(n, lambda = 5) * sample(c(NA, 1), size = n, replace = TRUE)
  g <- factor(sample(letters[1:3], size = n, replace = TRUE))
  y <- 2 + 0.5 * x1 - 0.3 * x2 + rnorm(n, sd = 2)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  mu <- mean(d$x1)                    # [block 1]
  sdv <- sd(d$x1)
  rng <- range(d$x1)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x2)                    # [block 2]
  sdv <- sd(d$x2)
  rng <- range(d$x2)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_3 <- function(d) {
  mu <- mean(d$y)                     # [block 3]
  sdv <- sd(d$y)
  rng <- range(d$y)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_4 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)      # [block 4]
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_6 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)       # [block 6]
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_7 <- function(d) {
  cnt <- sum(d$x1 > 0)                # [block 7]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ... (continue with the rest of the functions up to block 55)

analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 38]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ... (continue with the rest of the functions up to block 55)

analyze_block_53 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 53]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ... (continue with the rest of the functions up to block 55)

analyze_block_55 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 55]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (continue with the rest of the function calls up to res_55)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
# ... (continue with the rest of the print statements up to res_55)
