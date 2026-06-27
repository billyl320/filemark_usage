# --- Updated Blocks ---

# Block 22 (Update: Include x2 in the linear model)
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rsq <- summary(m)$r.squared
  return(rsq)
}

# Block 48 (Update: Ensure na.rm = TRUE for mean of x3)
analyze_block_48 <- function(d) {
  m <- mean(d$x3, na.rm = TRUE)
  return(m)
}

# Block 50 (Update: Standardize x1 by dividing by sd(x1))
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# Block 52 (Update: Standardize x1 by dividing by sd(x1))
analyze_block_52 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}
