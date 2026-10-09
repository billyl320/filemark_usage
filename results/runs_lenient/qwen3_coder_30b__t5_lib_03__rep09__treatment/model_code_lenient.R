mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
cnt <- sum(d$x1 > 1)                 # [block 38]
cnt <- sum(d$x1 > 1)                 # [block 53]
analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 38]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
