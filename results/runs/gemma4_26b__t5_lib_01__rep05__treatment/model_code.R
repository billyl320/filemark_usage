# ... (previous code)

# Block 15 (Updated from 0 to 1)
analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# Block 23 (Updated from median to mean)
analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# Block 35 (Updated from 0 to 1)
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# Block 48 (Updated from median to mean)
analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... (rest of the code)
