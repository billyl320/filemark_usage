# ... [Previous code remains unchanged] ...

# Block 22 updated to include x2 in the linear model
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ... [Previous code remains/updated as needed] ...

# Block 48 updated to use na.rm = TRUE for the mean of x3
analyze_block_48 <- function(d) {
  m <- mean(d$x3, na.rm = TRUE)
  m
}

# ... [Previous code remains unchanged] ...

# Block 50 updated to standardize x1 by dividing by sd(x1)
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  z
}

# ... [Rest of the script remains unchanged] ...
