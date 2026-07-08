# ... [Previous code remains unchanged] ...

# Block 22 was updated to include x2 in the linear model
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ... [Intermediate blocks remain unchanged] ...

# Block 48 was updated to use na.rm = TRUE for the mean calculation
analyze_block_48 <- function(d) {
  m <- mean(d$x3, na.rm = TRUE)
  m
}

# Block 50 was updated to use sd(d$x1) for standardization
analyze_block_50 <- function(d) {
  m <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m
}

# ... [Remaining code remains unchanged] ...
