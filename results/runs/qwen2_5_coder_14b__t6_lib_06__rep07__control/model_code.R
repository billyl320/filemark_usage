# Function to count observations with x1 > 1
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# Function to compute the mean of x3 with na.rm = TRUE
analyze_block_62 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

# Function to standardize x1 by dividing by sd(x1)
analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sdz = sdz, mnz = mnz))
}

# Function to count observations with x1 > 1
analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# Function to compute the mean of x3 with na.rm = TRUE
analyze_block_67 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}
