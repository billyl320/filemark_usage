# ... (previous blocks 1-11 remain unchanged)

# Block 12: Updated to include x2 in the linear model
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(m)$r.squared)
}

# ... (blocks 13-21 remain unchanged)

# Block 22: Updated to include x2 in the linear model
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(m)$r.squared)
}

# ... (blocks 23-44 remain unchanged)

# Block 45: Updated to use na.rm = TRUE for the mean of x3
analyze_block_45 <- function(d) {
  list(mu_x3 = mean(d$x3, na.rm = TRUE))
}

# ... (blocks 46-54 remain unchanged)

# Block 55: Updated to standardize x1 by dividing by sd(x1)
analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mu_z = mean(z), sd_z = sd(z))
}

# ... (rest of the script remains unchanged)
