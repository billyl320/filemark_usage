# ... (previous code remains unchanged)

# [Block 11 updated to use sd() instead of var()]
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  # ... (rest of block 11)
}

# [Block 13 updated to include x2]
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  # ... (rest of block 13)
}

# [Block 22 updated to use threshold 1 instead of 0]
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)
  # ... (rest of block 22)
}

# [Block 33 updated to include x2]
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  # ... (rest of block 33)
}

# ... (rest of the file remains unchanged)
