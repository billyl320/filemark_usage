# Analyze Block 17
analyze_block_17 <- function(d) {
  # Linear model with x2 included
  m <- lm(y ~ x1 + x2, data = d)
  
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Compute the mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Return results
  list(model = m,
       standardized_x1 = z,
       mu_x3 = mu_x3)
}

# Run the analysis for block 17
res_17 <- analyze_block_17(d)
