Here are the requested changes:


# ---- driver ----
set.seed(42)
d <- make_data()
res_96 <- analyze_block_96(d)

analyze_block_96 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Return results
  list(gm = gm, m = m, cnt = cnt, z = z)
}

res_96 <- analyze_block_96(d)

Note that I've added a new block `analyze_block_96` which implements the requested changes. The original blocks remain unchanged.
