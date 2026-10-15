<<<<<<< SEARCH
analyze_block_21 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
=======
analyze_block_21 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 21]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_21_lm_unused <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
>>>>>>> REPLACE
