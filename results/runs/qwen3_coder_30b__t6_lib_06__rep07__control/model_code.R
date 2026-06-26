# ---- analysis functions ----
analyze_block_1 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  list(mu = mu)
}

analyze_block_3 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  list(sdz = sdz)
}

analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  list(mu = mu)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
