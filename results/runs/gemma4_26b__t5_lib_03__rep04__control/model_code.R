# ... [Previous blocks 1-24 remain unchanged] ...

analyze_block_25 <- function(d) {
  # Updated to include na.rm = TRUE
  res <- list(
    mean_x3 = mean(d$x3, na.rm = TRUE)
  )
  return(res)
}

# ... [Blocks 26-37 remain unchanged] ...

analyze_block_38 <- function(d) {
  # Updated to check for x1 > 1 instead of x1 > 0
  res <- list(
    count_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# ... [Blocks 39-52 remain unchanged] ...

analyze_block_53 <- function(d) {
  # Updated to check for x1 > 1 instead of x1 > 0
  res <- list(
    count_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# ... [Remaining blocks and driver code remain unchanged] ...
