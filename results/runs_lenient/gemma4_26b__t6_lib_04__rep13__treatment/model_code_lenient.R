# ... (previous code)
analyze_block_5 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}
# ... (rest of code)
# ... (previous code)
analyze_block_11 <- function(d) {
  z <- (d$x - mean(d$x)) / sd(d$x)
  return(z)
}
# ... (rest of code)
# ... (previous code)
analyze_block_33 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  return(summary(m))
}
# ... (rest of code)
# ... (previous code)
analyze_block_77 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}
# ... (rest of code)
# ... (previous code)
analyze_block_86 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}
# ... (rest of code)
