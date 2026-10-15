<<<<<<< analyze_block_6
analyze_block_6 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 6]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_6 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean, na.rm = TRUE)         # [block 6]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> analyze_block_6

<<<<<<< analyze_block_26
analyze_block_26 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 26]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_26 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean, na.rm = TRUE)         # [block 26]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> analyze_block_26

<<<<<<< analyze_block_38
analyze_block_38 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 38]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_38 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 38]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> analyze_block_38

<<<<<<< analyze_block_39
analyze_block_39 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
=======
analyze_block_39 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d), cnt = sum(d$x1 > 1))
}
>>>>>>> analyze_block_39

<<<<<<< analyze_block_54
analyze_block_54 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 54]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
=======
analyze_block_54 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 54]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d), cnt = sum(d$x1 > 1))
}
>>>>>>> analyze_block_54

<<<<<<< analyze_block_55
analyze_block_55 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 55]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> analyze_block_55
