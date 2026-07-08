# ---- block 15 ----
analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- block 13 ----
analyze_block_13 <- function(d) {
  # group-wise summary of y by factor g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- block 20 ----
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- block 23 ----
analyze_block_23 <- function(d) {
  # group-wise summary of y by factor g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
