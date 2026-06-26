Sure, I'll make the requested changes to the script:

1. Standardize `x1` by dividing by `sd(x1)` (so `sdz == 1`).
2. Include `x2` in the linear model (`y ~ x1 + x2`) for this block.
3. Count observations with `x1 > 1` (not > 0).

Here is the updated script:

```r
# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_2 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_3 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_4 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_6 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_7 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_8 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_9 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_10 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_11 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_12 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_13 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_14 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_15 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_16 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_17 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_19 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_20 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_21 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_22 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_25 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_26 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_27 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_28 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_31 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_33 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_34 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_38 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_39 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_40 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_41 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_43 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_44 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_45 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_46 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_49 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_50 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_51 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_52 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_53 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_55 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_56 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_57 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_58 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_59 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_61 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_62 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_63 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_64 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_67 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_68 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_69 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_70 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_71 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_73 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_74 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_75 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_76 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_77 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_79 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_80 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_81 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_82 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_83 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_85 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_86 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_87 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_88 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_89 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_91 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_92 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_93 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_94 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_95 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_97 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  sdv <- sd(d$x1, na.rm = TRUE)
  rng <- range(d$x1, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_98 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  sdv <- sd(d$x2, na.rm = TRUE)
  rng <- range(d$x2, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_99 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  sdv <- sd(d$y, na.rm = TRUE)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_100 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
