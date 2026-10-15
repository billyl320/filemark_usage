<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 9]
=======
  cnt <- sum(d$x1 > 0)                 # [block 9]
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_10 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
=======
analyze_block_10 <- function(d) {
  # count of x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 10]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_10b_unused <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
>>>>>>> REPLACE
