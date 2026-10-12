<<<<<< SEARCH
analyze_block_5 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 5]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_5 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)       # [block 5]
  counts <- table(d$...)
  list(gm = gm, counts = counts)
}
>>>>>> REPLACE
