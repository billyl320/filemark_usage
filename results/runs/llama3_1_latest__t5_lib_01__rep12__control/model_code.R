# Modified analyze_block_15(d)
res_15 <- analyze_block_15_modified(d)

analyze_block_15_modified <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# Modified analyze_block_13(d)
res_13 <- analyze_block_13_modified(d)

analyze_block_13_modified <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Modified analyze_block_5(d)
res_5 <- analyze_block_5_modified(d)

analyze_block_5_modified <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# Modified analyze_block_23(d)
res_23 <- analyze_block_23_modified(d)

analyze_block_23_modified <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
