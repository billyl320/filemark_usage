# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  y <- 2 * x1 + 1.5 * x2 + rnorm(n, mean = 0, sd = 2)
  g <- sample(letters[1:4], n, replace = TRUE)
  
  data.frame(x1, x2, y, g)
}

analyze_block_1 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_2 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_3 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_4 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_5 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_6 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_7 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_8 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_9 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_10 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_11 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_12 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_13 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_14 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_15 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_16 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_17 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_18 <- function(d) {
  # Linear model with x1 and x2
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_19 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_20 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_21 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_22 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_23 <- function(d) {
  # Linear model with x1 and x2
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- driver ----

set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)

# Print results for verification
print(res_18)  # Linear model with x1 and x2
print(res_22)  # Count observations with x1 > 1
