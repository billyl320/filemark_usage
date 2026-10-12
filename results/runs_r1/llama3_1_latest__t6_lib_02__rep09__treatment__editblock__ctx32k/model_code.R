<<<<<<< analyze_block_20
m <- lm(y ~ x1 + x2, data = d)       # [block 20]
>>>>>>> analyze_block_20
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

<<<<<<< analyze_block_29
cnt <- sum(d$x1 > 0)                 # [block 29]
>>>>>>> analyze_block_29
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

<<<<<<< analyze_block_39
cnt <- sum(d$x1 > 0)                 # [block 39]
>>>>>>> analyze_block_39
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

<<<<<<< analyze_block_47
gm <- tapply(d$y, d$g, median)       # [block 47]
>>>>>>> analyze_block_47
analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

<<<<<<< analyze_block_61
mu <- mean(d$x3)                     # [block 61]
>>>>>>> analyze_block_61
analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
