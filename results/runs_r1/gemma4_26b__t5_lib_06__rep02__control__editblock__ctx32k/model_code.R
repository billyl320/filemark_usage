```r
<<<<<<< SEARCH
analyze_block_1 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 1]
  preds <- predict(m)
=======
analyze_block_1 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  preds <- predict(m)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 20]
  prop <- cnt / nrow(d)
=======
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 20]
  prop <- cnt / nrow(d)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_28 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 28]
  counts <- table(d$g)
=======
analyze_block_28 <- function(d) {
  # group-wise summary of y by factor g
  
