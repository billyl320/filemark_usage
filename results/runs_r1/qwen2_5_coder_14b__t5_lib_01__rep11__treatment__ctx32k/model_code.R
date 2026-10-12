analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 15]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 23]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
