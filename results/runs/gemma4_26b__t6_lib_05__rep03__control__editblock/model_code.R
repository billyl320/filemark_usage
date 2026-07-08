# ... (previous blocks 1-72)

# Block 73: Ensure mean of x3 uses na.rm = TRUE
analyze_block_73 <- function(d) {
  # Compute mean of x3, handling NAs
  m <- mean(d$x3, na.rm = TRUE)
  return(m)
}

# Block 77: Ensure linear model includes x2, standardization uses sd, and threshold is 1
analyze_block_77 <- function(d) {
  # 1. Include x2 in the model
  model <- lm(d$y ~ d$x1 + d$x2)
  
  # 2. Standardize x1 by dividing by sd(x1)
  x1_std <- d$x1 / sd(d$x1)
  
  # 3. Count observations where x1 > 1
  count_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  
  return(list(model = model, x1_std = x1_std, count = count_gt_1))
}

# ... (remaining blocks)
