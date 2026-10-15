<<<<<<< SEARCH
analyze_block_12 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 12]
=======
analyze_block_12 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 12]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_12b_unused_placeholder <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 12]
>>>>>>> REPLACE
