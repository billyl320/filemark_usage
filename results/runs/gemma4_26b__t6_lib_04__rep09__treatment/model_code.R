# ... (previous blocks)

# Block 5 (Updated to use mean instead of median)
analyze_block_5 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... (intermediate blocks)

# Block 11 (Updated to use sd instead of var)
analyze_block_11 <- function(d) {
  z <- scale(d$x)
  return(z)
}

# ... (intermediate blocks)

# Block 77 (Updated threshold from 0 to 1)
analyze_block_77 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate blocks)

# Block 86 (Updated to use sd instead of var)
analyze_block_86 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... (rest of the script)
