# Block 14: Count observations with x1 > 1
analyze_block_14 <- function(d) {
  sum(d$x1 > 1)
}

# Block 16: Compute mean of x3 with na.rm = TRUE
analyze_block_16 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# Block 19: Count observations with x1 > 1
analyze_block_19 <- function(d) {
  sum(d$x1 > 1)
}

# Block 12: Compute group means of y by g (mean)
analyze_block_12 <- function(d) {
  tapply(d$y, d$g, mean)
}
