# ... (previous blocks 1-20 remain unchanged)

# Block 21 (Based on instruction: "Include x2 in the linear model")
# Note: If block 21 was previously 'y ~ x1', it is now 'y ~ x1 + x2'
analyze_block_21 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... (blocks 22-27 remain unchanged)

# Block 28 (Based on instruction: "Compute group means of y by g (mean, not median)")
# Note: If block 28 was previously using median, it is now using mean
analyze_block_28 <- function(d) {
  aggregate(y ~ g, data = d, FUN = mean)
}

# ... (blocks 29-36 remain unchanged)

# Block 37 (Based on instruction: "Count observations with x1 > 1")
# Note: If block 37 was previously 'x1 > 0', it is now 'x1 > 1'
analyze_block_37 <- function(d) {
  sum(d$x1 > 1)
}

# ... (remaining blocks remain unchanged)
