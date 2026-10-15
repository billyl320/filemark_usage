<<<<<<< analyze_block_21 <- function(d) {
=======
analyze_block_21 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> 

<<<<<<< analyze_block_38 <- function(d) {
=======
analyze_block_38 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 38]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> 

<<<<<<< analyze_block_60 <- function(d) {
=======
analyze_block_60 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 60]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> 

<<<<<<< analyze_block_66 <- function(d) {
=======
analyze_block_66 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 66]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> 

<<<<<<< analyze_block_93 <- function(d) {
=======
analyze_block_93 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 93]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> 
