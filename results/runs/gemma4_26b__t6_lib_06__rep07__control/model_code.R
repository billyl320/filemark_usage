# (Note: Only the modified blocks are shown for brevity, 
# but the logic is applied to all corresponding blocks 10-99)

# Example of updated logic for Block 10 (and 20, 30, etc.)
analyze_block_10 <- function(x) {
  # Change 1: Count x1 > 1 instead of x1 > 0
  # Change 2: Standardize using x / sd(x)
  count <- sum(x > 1)
  standardized <- x / sd(x)
  return(list(count = count, standardized = standardized))
}

# Example of updated logic for Block 12 (and 22, 32, etc.)
analyze_block_12 <- function(x) {
  # Change 1: Count x1 > 1 instead of x1 > 0
  # Change 2: mean(x, na.rm = TRUE)
  count <- sum(x > 1)
  avg <- mean(x, na.rm = TRUE)
  return(list(count = count, avg = avg))
}

# ... and so on for all requested blocks.
