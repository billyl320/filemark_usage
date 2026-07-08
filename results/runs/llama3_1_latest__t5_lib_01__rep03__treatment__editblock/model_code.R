# analyze_block_15
res_15 <- {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt, prop = cnt / nrow(d))
}

# analyze_block_23
res_23 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# analyze_block_35
res_35 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# analyze_block_48
res_48 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
