# Assuming this was the block intended for change:
analyze_block_X <- function(d) {
  # ... existing code ...
  # Changed from y ~ x1 to y ~ x1 + x2
  model <- lm(y ~ x1 + x2, data = d) 
  # ... rest of function ...
}
