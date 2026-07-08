# ---- block 60 ----
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- block 57 ----
analyze_block_57 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv, rng = rng)
}

# ---- block 59 ----
analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- block 60 ----
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- block 92 ----
analyze_block_92 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv, rng = rng)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_57 <- analyze_block_57(d)
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)
res_92 <- analyze_block_92(d)
