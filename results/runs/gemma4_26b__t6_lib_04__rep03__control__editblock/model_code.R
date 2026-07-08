# Assuming this refers to a block calculating group means
# Change from median/other to mean
analyze_block_X <- function(data) {
  # ... existing code ...
  group_means <- aggregate(y ~ g, data = data, FUN = mean) 
  # ... existing code ...
}
