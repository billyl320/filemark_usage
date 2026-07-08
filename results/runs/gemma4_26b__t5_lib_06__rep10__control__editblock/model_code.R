# Block 28 (Modified to use mean instead of median)
analyze_block_28 <- function(d) {
  # ... (previous code)
  # Changed from median to mean as per instruction
  res <- aggregate(y ~ group, data = d, FUN = mean) 
  # ... (rest of code)
}
