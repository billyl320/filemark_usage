<<<<<<< analyze_block_5
analyze_block_5 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 5]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> analyze_block_5

<<<<<<< analyze_block_23
analyze_block_23 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 23]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> analyze_block_23

<<<<<<< analyze_block_15
analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 15]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> analyze_block_15

<<<<<<< analyze_block_33
analyze_block_33 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 33]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> analyze_block_33
