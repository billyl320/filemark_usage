# ... (previous blocks 1-1 and 3-43 remain unchanged)

# Updated analyze_block_2 to use sd() instead of var() for proper standardization
analyze_block_2 <- function(d) {
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  z2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
  z3 <- (d$x3 - mean(d$x3)) / sd(d$x3)
  z4 <- (d$x4 - mean(d$x4)) / sd(d$x4)
  return(list(z1 = z1, z2 = z2, z3 = z3, z4 = z4))
}

# ... (blocks 23-43 remain unchanged)

# Updated analyze_block_44 to include x2 in the linear model
analyze_block_44 <- function(d) {
  m1 <- lm(y ~ x1 + x2, data = d)
  m2 <- lm(y ~ x1 + x2, data = d)
  m3 <- lm(y ~ x1 + x2, data = d)
  m4 <- lm(y ~ x1 + x2, data = d)
  return(list(m1 = m1, m2 = m2, m3 = m3, m4 = m4))
}

# ... (blocks 45-94 remain unchanged)

# Updated analyze_block_95 to handle NAs in mean calculation
analyze_block_95 <- function(d) {
  mu1 <- mean(d$x1, na.rm = TRUE)
  mu2 <- mean(d$x2, na.rm = TRUE)
  mu3 <- mean(d$x3, na.rm = TRUE)
  mu4 <- mean(d$x4, na.rm = TRUE)
  return(list(mu1 = mu1, mu2 = mu2, mu3 = mu3, mu4 = mu4))
}

# Updated analyze_block_96 to handle NAs in mean calculation
analyze_block_96 <- function(d) {
  mu1 <- mean(d$x1, na.rm = TRUE)
  mu2 <- mean(d$x2, na.rm = TRUE)
  mu3 <- mean(d$x3, na.rm = TRUE)
  mu4 <- mean(d$x4, na.rm = TRUE)
  return(list(mu1 = mu1, mu2 = mu2, mu3 = mu3, mu4 = mu4))
}

# ... (remaining code remains unchanged)
