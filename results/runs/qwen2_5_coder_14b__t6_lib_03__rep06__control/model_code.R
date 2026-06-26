# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    y = rnorm(n),
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Analysis block 1 code here
  return(list(mean_y = mean(d$y), sd_x1 = sd(d$x1)))
}

analyze_block_2 <- function(d) {
  # Analysis block 2 code here
  return(list(mean_x1 = mean(d$x1), sd_x2 = sd(d$x2)))
}

# ... (other analysis blocks remain unchanged)

analyze_block_62 <- function(d) {
  z <- d$x1 / sd(d$x1)
  return(list(sdz = sd(z)))
}

analyze_block_72 <- function(d) {
  z <- d$x1 / sd(d$x1)
  return(list(sdz = sd(z)))
}

analyze_block_82 <- function(d) {
  z <- d$x1 / sd(d$x1)
  return(list(sdz = sd(z)))
}

analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(list(rmse = sqrt(mean(residuals(m)^2))))
}

analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(list(rmse = sqrt(mean(residuals(m)^2))))
}

analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(list(rmse = sqrt(mean(residuals(m)^2))))
}

analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged)

res_62 <- analyze_block_62(d)
res_72 <- analyze_block_72(d)
res_82 <- analyze_block_82(d)

res_64 <- analyze_block_64(d)
res_74 <- analyze_block_74(d)
res_84 <- analyze_block_84(d)

res_95 <- analyze_block_95(d)
