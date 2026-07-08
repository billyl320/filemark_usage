# ... [previous code remains unchanged]

# Updated block 15 to use threshold 1 instead of 0
analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... [intermediate code remains unchanged]

# Updated block 23 to use mean instead of median
analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... [intermediate code remains unchanged]

# Updated block 35 to use threshold 1 instead of 0
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... [intermediate code remains unchanged]

# Updated block 48 to use mean instead of median
analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... [rest of the script remains unchanged]
