# ... (previous code remains unchanged)

# Updated analyze_block functions based on feedback

# Block 15 (previously used 0, now uses 1)
analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1) # Fixed: threshold changed from 0 to 1
  return(cnt)
}

# Block 23 (previously used median, now uses mean)
analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean) # Fixed: changed median to mean
  return(gm)
}

# Block 35 (previously used 0, now uses 1)
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1) # Fixed: threshold changed from 0 to 1
  return(cnt)
}

# Block 48 (previously used median, now uses mean)
analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean) # Fixed: changed median to mean
  return(gm)
}

# ... (rest of the script remains unchanged)
