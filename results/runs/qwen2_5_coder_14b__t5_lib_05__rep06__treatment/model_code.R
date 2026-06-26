# ---- library ----
library(dplyr)

# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(c("A", "B"), n, replace = TRUE)
  x3 <- rnorm(n, mean = 40, sd = 8)
  x3[sample(1:n, size = 100)] <- NA  # Introduce some missing values
  data.frame(x1, x2, y, g, x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 3]
  summary(m)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 4]
  summary(m)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 5]
  summary(m)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 6]
  summary(m)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 7]
  summary(m)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 8]
  summary(m)
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 9]
  summary(m)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 10]
  summary(m)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 11]
  summary(m)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 12]
  summary(m)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 13]
  summary(m)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 14]
  summary(m)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 15]
  summary(m)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 16]
  summary(m)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 17]
  summary(m)
}

analyze_block_18 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 18]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_19 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 19]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_20 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 20]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_21 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 21]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 22]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_23 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 23]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_24 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 24]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_26 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 26]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 27]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_28 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 28]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_29 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 29]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 30]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_31 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 31]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 32]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_33 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 33]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_34 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 34]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 35]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 36]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 37]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_38 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 38]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_39 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 39]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 40]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_41 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 41]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 42]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_43 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 43]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_44 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 44]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 45]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_46 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 46]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)     # [block 47]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_49 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 49]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- driver code ----
d <- make_data()

res_list <- list()
for (i in 1:50) {
  res_list[[i]] <- do.call(paste0("analyze_block_", i), list(d))
}

# Print results for the first few blocks
print(res_list[1:3])
