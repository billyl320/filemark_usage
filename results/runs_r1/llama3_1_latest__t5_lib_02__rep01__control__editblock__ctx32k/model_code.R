# ... (lines before analyze_block_29)

analyze_block_29 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 29]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ... (lines between analyze_block_29 and analyze_block_30)

analyze_block_41 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ... (lines between analyze_block_42 and analyze_block_43)

analyze_block_44 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 44]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ... (lines between analyze_block_45 and analyze_block_46)

analyze_block_47 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 47]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
