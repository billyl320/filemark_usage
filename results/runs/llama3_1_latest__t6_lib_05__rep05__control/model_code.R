# ---- Block 57 ----
analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(model = m, rmse = summary(m)$sigma)
  return(res)
}

# ---- Block 58 ----
analyze_block_58 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(std_x1 = z, sdz = sd(z))
  return(res)
}

# ---- Block 59 ----
analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(std_x1 = z, sdz = sd(z), mnz = mean(z))
  return(res)
}

# ---- Block 60 ----
analyze_block_60 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu)
  return(res)
}

# ---- Block 61 ----
analyze_block_61 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  res <- list(cnt = cnt, prop = prop)
  return(res)
}
