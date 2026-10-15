<<<<<<< analyze_block_21 <- function(d) {
=======
analyze_block_21 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 21]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_30 <- function(d) {
=======
analyze_block_30 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> REPLACE

<<<<<<< analyze_block_40 <- function(d) {
=======
analyze_block_40 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 40]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_48 <- function(d) {
=======
analyze_block_48 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_62 <- function(d) {
=======
analyze_block_62 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 62]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE
