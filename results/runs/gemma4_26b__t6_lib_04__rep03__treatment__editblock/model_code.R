# ... (previous blocks 1-4)

# Block 5 updated: changed median to mean
analyze_block_5 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... (blocks 6-10)

# Block 11 updated: changed var(d$x) to sd(d$x) for correct standardization
analyze_block_11 <- function(d) {
  z <- (d$x - mean(d$x)) / sd(d$x)
  return(z)
}

# ... (blocks 12-76)

# Block 77 updated: changed threshold from 0 to 1
analyze_block_77 <- function(d) {
  cnt <- sum(d$x > 1)
  return(cnt)
}

# ... (blocks 78-85)

# Block 86 updated: changed var(d$x) to sd(d$x) for correct standardization
analyze_block_86 <- function(d) {
  z <- (d$x - mean(d$x)) / sd(d$x)
  return(z)
}

# ... (remaining blocks)
