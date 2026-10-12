analyze_block_11 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_77 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 77]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_86 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 86]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_33 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_10 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 10]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_20 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 20]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_30 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 30]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_40 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 40]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_50 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 50]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_60 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 60]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_70 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 70]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_80 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 80]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_90 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 90]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
