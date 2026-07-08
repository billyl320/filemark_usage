Here's the modified script with the requested changes applied to blocks 1-55:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_2 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_3 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_4 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_5 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_6 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_7 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_8 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_9 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_10 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_11 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_12 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_13 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_14 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_15 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_16 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_17 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_18 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_19 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_20 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_21 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_22 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_23 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_24 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_25 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_26 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_27 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_28 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_29 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_30 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_31 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_32 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_33 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_34 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_35 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_36 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_37 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_38 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_39 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_40 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_41 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_42 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_43 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_44 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_45 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_46 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_47 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_48 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_49 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_50 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_51 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu <- mean(d$x3, na.rm = TRUE)
  list(model = m, sdz = sd(z), mu = mu)
}

analyze_block_52 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  m <- lm(y ~ x1 + x2, data = d)
  z <- (d$x1 -
