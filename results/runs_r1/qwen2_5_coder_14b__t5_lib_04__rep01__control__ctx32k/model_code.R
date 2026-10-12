analyze_block_6 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 6]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_7 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 7]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_22 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 22]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
