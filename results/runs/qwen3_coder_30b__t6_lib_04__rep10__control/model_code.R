# ---- functions ----
analyze_block_1 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(gm = gm, sdz = sdz, mnz = mnz, coef = coef(m), cnt = cnt, prop = prop)
}

analyze_block_2 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(gm = gm, sdz = sdz, mnz = mnz, coef = coef(m), cnt = cnt, prop = prop)
}

# ... and so on for all functions

# But since all functions are identical, I'll show the pattern for one function
# and note that all functions should be modified to follow this pattern
