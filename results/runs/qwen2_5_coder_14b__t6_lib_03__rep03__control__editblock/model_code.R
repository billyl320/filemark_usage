# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n)
  )
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  sdz <- sd(d$x1)
  mnz <- mean(d$x1)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_3 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_6 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_7 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_8 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_9 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_11 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_12 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_13 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_14 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_15 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_16 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_20 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_21 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_23 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_24 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_26 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_27 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_29 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_30 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_35 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_36 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_38 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_39 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_41 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_42 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_43 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_44 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_45 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_47 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  cnts <- table(d$g)
  list(gm = gm, cnts = cnts)
}

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mnz <- mean(z)
  list(z = z, mnz = mnz)
}

analyze_block_50 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- driver code ----
d <- make_data()

res1 <- analyze_block_1(d)
print(res1)

res2 <- analyze_block_2(d)
print(res2)

# ... (repeat for all blocks)
