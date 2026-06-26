# Function to count observations with x1 > 1
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# Function to compute group means of y by g (mean, not median)
analyze_block_63 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# Function to include x2 in the linear model (y ~ x1 + x2)
analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# Function to standardize x1 by dividing by sd(x1) (so sdz == 1)
analyze_block_69 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sdz = sdz, mnz = mnz))
}

# Function to compute the mean of x3 with na.rm = TRUE so it is not NA
analyze_block_72 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}
