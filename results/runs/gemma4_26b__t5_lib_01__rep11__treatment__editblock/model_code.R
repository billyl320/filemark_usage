# ... (previous code remains unchanged)

# Block 15 (Updated)
analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate blocks)

# Block 23 (Updated)
analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... (intermediate blocks)

# Block 35 (Updated)
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate blocks)

# Block 48 (Updated)
analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... (rest of the script remains unchanged)
