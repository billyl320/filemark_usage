<<<<<<< SEARCH
analyze_block_2 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 2]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_2 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)       # [block 2]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
