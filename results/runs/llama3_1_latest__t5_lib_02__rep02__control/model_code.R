# Analyze block functions
analyze_block_1 <- function(d) {
  # mean of x1
  return(mean(d$x1))
}

analyze_block_2 <- function(d) {
  # mean of x2
  return(mean(d$x2))
}

analyze_block_3 <- function(d) {
  # median of x1
  return(median(d$x1))
}

# ... (rest of the blocks remain the same)

analyze_block_11 <- function(d) {
  # count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_12 <- function(d) {
  # group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (rest of the blocks remain the same)

analyze_block_41 <- function(d) {
  # mean of x3 with na.rm = TRUE
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_44 <- function(d) {
  # count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ... (rest of the blocks remain the same)

# Driver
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
# ... (rest of the blocks remain the same)
