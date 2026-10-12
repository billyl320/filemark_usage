>>>>>>> [block 7]
analyze_block_7 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # corrected the formula to include x2
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

<<<<<<< [block 9]
analyze_block_9 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # changed to mean instead of median
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> [block 9]

<<<<<<< [block 17]
analyze_block_17 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # corrected the formula to include x2
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> [block 17]

<<<<<<< [block 6]
analyze_block_11 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # changed to count observations with x1 > 1
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> [block 11]
