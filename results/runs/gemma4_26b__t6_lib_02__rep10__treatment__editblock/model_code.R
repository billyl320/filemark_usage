# ... [Lines 1-199 remain unchanged]

# Updated block 20 to include x2
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ... [Lines 201-288 remain unchanged]

# Updated block 29 to use threshold 1
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

# ... [Lines 290-388 remain unchanged]

# Updated block 39 to use threshold 1
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

# ... [Lines 390-459 remain unchanged]

# Updated block 47 to use mean instead of median
analyze_block_47 <- function(d) {
  res <- tapply(d$y, d$g, mean)
  res
}

# ... [Lines 461-469 remain unchanged]

# Updated block 61 to handle NAs
analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  mu
}

# ... [Lines 471-end remain unchanged]
