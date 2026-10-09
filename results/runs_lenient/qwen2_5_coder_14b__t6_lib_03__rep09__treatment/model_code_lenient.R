   z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
   mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
   m <- lm(y ~ x1 + x2, data = d)            # [block 44]
   m <- lm(y ~ x1 + x2, data = d)            # [block 89]
   mu <- mean(d$x3, na.rm = TRUE)                     # [block 95]
# ---- seed.R ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  x3 <- x1 + x2 + rnorm(n, sd = 0.5)
  x3[sample(1:n, size = floor(n * 0.1))] <- NA
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  list(z = z)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_4 <- function(d) {
  lm(y ~ x1 + x2, data = d) # [block 4]
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
  list(mu = mu)
}

# ... (remaining functions remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (remaining calls remain unchanged)

# ---- end of seed.R ----
