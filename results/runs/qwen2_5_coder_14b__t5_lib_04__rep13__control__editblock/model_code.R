# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1)
  y <- 2 * x1 + 1.5 * x2 + rnorm(n, sd = 2)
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
  # Group-wise summary of y by g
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
  # Group-wise summary of y by g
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
  # Group-wise summary of y by g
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
  # Group-wise summary of y by g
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
  # Group-wise summary of y by g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (repeat the above pattern for blocks 11 to 55)

analyze_block_49 <- function(d) {
  # Group-wise summary of y by g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_50 <- function(d) {
  # Standardize x1
  d$x1_standardized <- scale(d$x1)
  sdz <- sd(d$x1_standardized)
  list(sdz = sdz)
}

analyze_block_51 <- function(d) {
  # Group-wise summary of y by g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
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

# ... (repeat the above pattern for blocks 11 to 55)

res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
