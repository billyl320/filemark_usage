# Example of the corrected block (Apply this logic to all regression blocks)
analyze_block_21 <- function(d) {
  # ... existing code ...
  # Ensure the formula includes x2
  model <- lm(y ~ x1 + x2, data = d) 
  # ... rest of function ...
}
