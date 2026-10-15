<<<<<<< block_15
analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 0
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

<<<<<<< block_23
gm <- tapply(d$y, d$g, median)       # [block 23]
=======
gm <- tapply(d$y, d$g, mean)         # [block 23]
>>>>>>> REPLACE

<<<<<<< block_45
analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 0
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

<<<<<<< block_48
gm <- tapply(d$y, d$g, median)       # [block 48]
=======
gm <- tapply(d$y, d$g, mean)         # [block 48]
>>>>>>> REPLACE

<<<<<<< block_55
analyze_block_55 <- function(d) {
  # how many observations have x1 greater than 0
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_55 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
