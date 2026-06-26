# ---- make_data ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n)
  )
  return(d)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_6 ----
analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_7 ----
analyze_block_7 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_8 ----
analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_9 ----
analyze_block_9 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_10 ----
analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_11 ----
analyze_block_11 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_12 ----
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_13 ----
analyze_block_13 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_14 ----
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_16 ----
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_17 ----
analyze_block_17 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_19 ----
analyze_block_19 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_20 ----
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_21 ----
analyze_block_21 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_22 ----
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_23 ----
analyze_block_23 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_24 ----
analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_25 ----
analyze_block_25 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_26 ----
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_27 ----
analyze_block_27 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_28 ----
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- analyze_block_29 ----
analyze_block_29 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

# ---- analyze_block_30 ----
analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$coefficients
  return(res)
}

# ---- driver code ----
d <- make_data()

res_list <- list()
for (i in 1:30) {
  block_name <- paste0("analyze_block_", i)
  res_list[[block_name]] <- do.call(block_name, list(d))
}

print(res_list)
