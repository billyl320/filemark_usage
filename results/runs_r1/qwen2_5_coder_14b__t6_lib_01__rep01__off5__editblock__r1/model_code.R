<<<<<<< analyze_block_36 <- function(d) {
=======
analyze_block_36 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> REPLACE

<<<<<<< analyze_block_49 <- function(d) {
=======
analyze_block_49 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 49]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_72 <- function(d) {
=======
analyze_block_72 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 72]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_80 <- function(d) {
=======
analyze_block_80 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 80]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_88 <- function(d) {
=======
analyze_block_88 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 88]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
