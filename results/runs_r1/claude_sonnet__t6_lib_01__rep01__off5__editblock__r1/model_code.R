<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 35]
=======
  cnt <- sum(d$x1 > 1)                 # [block 35]
>>>>>>> REPLACE
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 48]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 48]
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_72 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 72]
=======
analyze_block_72 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 72]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_72b_unused <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 72]
>>>>>>> REPLACE
<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 79]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 79]
>>>>>>> REPLACE
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 87]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 87]
>>>>>>> REPLACE
