<<<<<<< analyze_block_2 <- function(d) {
=======
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> REPLACE

<<<<<<< analyze_block_6 <- function(d) {
=======
analyze_block_6 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 6]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_7 <- function(d) {
=======
analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> REPLACE

<<<<<<< analyze_block_8 <- function(d) {
=======
analyze_block_8 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 8]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE
