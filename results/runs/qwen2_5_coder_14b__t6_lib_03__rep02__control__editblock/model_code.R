# ---- data generation ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n)
  )
  
  # Introduce missing values in x3
  d$x3 <- rnorm(n)
  d$x3[sample(1:n, n/10)] <- NA
  
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  res <- list(mu_x1 = mu_x1, sd_x1 = sd_x1)
  return(res)
}

analyze_block_2 <- function(d) {
  mu_y <- mean(d$y)
  sd_y <- sd(d$y)
  res <- list(mu_y = mu_y, sd_y = sd_y)
  return(res)
}

analyze_block_3 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  res <- list(mu_x2 = mu_x2, sd_x2 = sd_x2)
  return(res)
}

analyze_block_4 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3, sd_x3 = sd_x3)
  return(res)
}

analyze_block_5 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  res <- list(cor_xy = cor_xy)
  return(res)
}

analyze_block_6 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  res <- list(cor_x2y = cor_x2y)
  return(res)
}

analyze_block_7 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2)
  res <- list(cor_x1x2 = cor_x1x2)
  return(res)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

analyze_block_9 <- function(d) {
  sdz <- sd(d$x1) / sd(d$x1)
  mn_z <- mean(d$x1) / sd(d$x1)
  res <- list(sdz = sdz, mn_z = mn_z)
  return(res)
}

analyze_block_10 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3, sd_x3 = sd_x3)
  return(res)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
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
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
