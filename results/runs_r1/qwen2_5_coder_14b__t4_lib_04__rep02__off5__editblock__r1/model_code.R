<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 1]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_2 <- function(d) {
=======
analyze_block_2 <- function(d) {       # Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.
>>>>>>> REPLACE

<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 6]
=======
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 6]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_6 <- function(d) {
=======
analyze_block_6 <- function(d) {       # This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).
>>>>>>> REPLACE

<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_12 <- function(d) {
=======
analyze_block_12 <- function(d) {       # Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.
>>>>>>> REPLACE

<<<<<<< SEARCH
  m <- lm(y ~ x1, data = d)            # [block 13]
=======
  m <- lm(y ~ x1 + x2, data = d)       # [block 13] This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_14 <- function(d) {
=======
analyze_block_14 <- function(d) {       # This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.
>>>>>>> REPLACE
