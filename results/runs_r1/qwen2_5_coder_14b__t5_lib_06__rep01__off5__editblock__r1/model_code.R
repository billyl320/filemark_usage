<<<<<<< analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 2]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
=======
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
>>>>>>> REPLACE

<<<<<<< analyze_block_21 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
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
>>>>>>> REPLACE

<<<<<<< analyze_block_29 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 29]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_29 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 29]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_38 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 38]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_38 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 38]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
