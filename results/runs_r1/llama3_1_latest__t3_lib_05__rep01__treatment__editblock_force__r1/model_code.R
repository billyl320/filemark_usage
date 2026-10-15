>>>>>>> SEARCH
cnt <- sum(d$x1 > 1)                 # [block 1]
<<<<<<<< REPLACE
cnt <- sum(d$x1 > 1)
<<<<<<< SEARCH
}
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 2]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)
<<<<<<< SEARCH
}
analyze_block_5 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 5]
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
<<<<<<< SEARCH
}
