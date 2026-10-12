```r
<<<<<<<< SEARCH
analyze_block_20 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 20]
  preds <- predict(m)
=======
analyze_block_20 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  preds <- predict(m)
>>>>>>>>> REPLACE
<<<<<<<< SEARCH
analyze_block_29 <- function(d) {
  # how many observations have x1 greater
