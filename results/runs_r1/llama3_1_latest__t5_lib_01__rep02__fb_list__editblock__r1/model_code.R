<<<<<<< BLOCK_15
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
>>>>>>> BLOCK_15

<<<<<<< BLOCK_23
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> BLOCK_23

<<<<<<< BLOCK_48
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> BLOCK_48

<<<<<<< BLOCK_35
analyze_block_35 <- function(d) {
  # how many observations have x1 greater than 0
  cnt <- sum(d$x1 > 0)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_35 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> BLOCK_35
