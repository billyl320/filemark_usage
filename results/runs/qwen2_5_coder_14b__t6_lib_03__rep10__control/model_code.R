# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA, sd = 1)
  )
  d$x3[1:10] <- NA  # Introduce some missing values in x3
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sigma_x1 <- sd(d$x1)
  return(list(mu_x1 = mu_x1, sigma_x1 = sigma_x1))
}

analyze_block_2 <- function(d) {
  mu_x2 <- mean(d$x2)
  sigma_x2 <- sd(d$x2)
  return(list(mu_x2 = mu_x2, sigma_x2 = sigma_x2))
}

analyze_block_3 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sigma_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sigma_x3 = sigma_x3))
}

analyze_block_4 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  return(list(z_x1 = z_x1))
}

analyze_block_5 <- function(d) {
  z_x2 <- d$x2 / sd(d$x2)
  return(list(z_x2 = z_x2))
}

analyze_block_6 <- function(d) {
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  return(list(z_x3 = z_x3))
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_9 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sigma_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sigma_x3 = sigma_x3))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(summary(res_7))
print(summary(res_8))
print(res_9)
