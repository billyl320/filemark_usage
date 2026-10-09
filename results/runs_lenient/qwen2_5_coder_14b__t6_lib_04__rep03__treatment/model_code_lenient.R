analyze_block_5 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 5]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 33]
  coefs <- coef(m)
  residuals <- residuals(m)
  list(coefs = coefs, residuals = residuals)
}
analyze_block_77 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 77]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
analyze_block_86 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 86]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
