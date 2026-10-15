<<<<<<< SEARCH
analyze_block_3 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
=======
analyze_block_3 <- function(d) {
  # average of x3, which contains missing values
  m <- lm(y ~ x1 + x2, data = d)       # [block 3]
  mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
>>>>>>> REPLACE
