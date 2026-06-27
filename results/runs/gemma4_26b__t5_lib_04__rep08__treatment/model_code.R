# ... (previous code remains the same)

# Block 11 update: Corrected standardization to use sd() instead of var()
# Original: z <- (x - mean(x)) / var(x)
# Updated:
analyze_block_11 <- function(d) {
  x <- d$x1
  z <- (x - mean(x)) / sd(x)
  return(z)
}

# ... (intermediate blocks)

# Block 13 update: Included x2 in the model as per feedback
analyze_block_13 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  return(summary(m))
}

# ... (intermediate blocks)

# Block 22 update: Corrected threshold from 0 to 1
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate blocks)

# Block 33 update: Included x2 in the model as per feedback
analyze_block_33 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  return(summary(m))
}

# ... (rest of the script remains the same)
