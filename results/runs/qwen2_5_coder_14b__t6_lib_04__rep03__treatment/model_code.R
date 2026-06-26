analyze_block_5 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 5]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
