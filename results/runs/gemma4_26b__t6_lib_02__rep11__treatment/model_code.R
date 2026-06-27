# ... (previous code remains unchanged)

# Block 20 updated to include both predictors
# [Lines 300-305 approx]
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (intermediate code remains unchanged)

# Block 29 updated to correct threshold
# [Lines 380-385 approx]
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code remains unchanged)

# Block 39 updated to correct threshold
# [Lines 480-485 approx]
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code remains unchanged)

# Block 47 updated to use mean instead of median
# [Lines 560-565 approx]
analyze_block_47 <- function(d) {
  grp_stats <- aggregate(y ~ g, data = d, FUN = mean)
  return(grp_stats)
}

# ... (intermediate code remains unchanged)

# Block 61 updated to handle NAs in x3
# [Lines 690-695 approx]
analyze_block_61 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(mu_x3)
}

# ... (rest of the script remains unchanged)
