# ---- seed.R ----

# Function to generate data
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1, data = d)                 # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x2, data = d)                 # [block 3]
  summary(m)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 4]
  summary(m)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 5]
  summary(m)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 6]
  summary(m)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 7]
  summary(m)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 8]
  summary(m)
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 9]
  summary(m)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 10]
  summary(m)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 11]
  summary(m)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 12]
  summary(m)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 13]
  summary(m)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 14]
  summary(m)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 15]
  summary(m)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 16]
  summary(m)
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)             # [block 17]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 18]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 19]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 20]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 21]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)             # [block 22]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 23]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 24]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 25]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 26]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_27 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)             # [block 27]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 28]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 29]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 30]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 31]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)             # [block 32]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 33]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 34]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 35]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)           # [block 36]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)             # [block 37]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 38]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 39]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 40]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- driver code ----

d <- make_data()

res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d)
)

# Print results
for (i in seq_along(res_list)) {
  cat("Results for block", i, ":\n")
  print(res_list[[i]])
  cat("\n")
}
