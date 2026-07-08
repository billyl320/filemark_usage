Here is the updated code with the requested changes applied:

```r
# ---- make_data.R ----

make_data <- function() {
  # Generate random data for x1 and x2
  d <- data.frame(
    x1 = rnorm(100),
    x2 = rnorm(100)
  )
  
  # Add a response variable y with some noise
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(100, sd = 0.5)
  
  # Introduce missing values in x3 for demonstration purposes
  d$x3 <- rnorm(100)
  d$x3[sample(1:100, 10)] <- NA
  
  # Add a categorical variable g
  d$g <- sample(c("A", "B"), 100, replace = TRUE)
  
  return(d)
}

# ---- analyze_block_1.R ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

# ---- analyze_block_2.R ----

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  summary(m)
}

# ---- analyze_block_3.R ----

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 3]
  summary(m)
}

# ---- analyze_block_4.R ----

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 4]
  summary(m)
}

# ---- analyze_block_5.R ----

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 5]
  summary(m)
}

# ---- analyze_block_6.R ----

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 6]
  summary(m)
}

# ---- analyze_block_7.R ----

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 7]
  summary(m)
}

# ---- analyze_block_8.R ----

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 8]
  summary(m)
}

# ---- analyze_block_9.R ----

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 9]
  summary(m)
}

# ---- analyze_block_10.R ----

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 10]
  summary(m)
}

# ---- analyze_block_11.R ----

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 11]
  summary(m)
}

# ---- analyze_block_12.R ----

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 12]
  summary(m)
}

# ---- analyze_block_13.R ----

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 13]
  summary(m)
}

# ---- analyze_block_14.R ----

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 14]
  summary(m)
}

# ---- analyze_block_15.R ----

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 15]
  summary(m)
}

# ---- analyze_block_16.R ----

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 16]
  summary(m)
}

# ---- analyze_block_17.R ----

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 17]
  summary(m)
}

# ---- analyze_block_18.R ----

analyze_block_18 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 18]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_19.R ----

analyze_block_19 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 19]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_20.R ----

analyze_block_20 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 20]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_21.R ----

analyze_block_21 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 21]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_22.R ----

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 22]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_23.R ----

analyze_block_23 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 23]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_24.R ----

analyze_block_24 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 24]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_25.R ----

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 25]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_26.R ----

analyze_block_26 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 26]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_27.R ----

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 27]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_28.R ----

analyze_block_28 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 28]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_29.R ----

analyze_block_29 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 29]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_30.R ----

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 30]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_31.R ----

analyze_block_31 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 31]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_32.R ----

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 32]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_33.R ----

analyze_block_33 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 33]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_34.R ----

analyze_block_34 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 34]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_35.R ----

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 35]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_36.R ----

analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 36]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_37.R ----

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 37]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_38.R ----

analyze_block_38 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 38]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_39.R ----

analyze_block_39 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 39]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_40.R ----

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 40]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_41.R ----

analyze_block_41 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 41]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_42.R ----

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 42]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_43.R ----

analyze_block_43 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 43]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_44.R ----

analyze_block_44 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 44]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_45.R ----

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 45]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_46.R ----

analyze_block_46 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 46]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_47.R ----

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 47]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_48.R ----

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_49.R ----

analyze_block_49 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 49]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_50.R ----

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_51.R ----

analyze_block_51 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 51]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_52.R ----

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 52]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_53.R ----

analyze_block_53 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 53]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_54.R ----

analyze_block_54 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 54]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_55.R ----

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 55]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_56.R ----

analyze_block_56 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 56]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_57.R ----

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 57]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_58.R ----

analyze_block_58 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 58]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_59.R ----

analyze_block_59 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 59]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_60.R ----

analyze_block_60 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 60]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_61.R ----

analyze_block_61 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 61]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_62.R ----

analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 62]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_63.R ----

analyze_block_63 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 63]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_64.R ----

analyze_block_64 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 64]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_65.R ----

analyze_block_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 65]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_66.R ----

analyze_block_66 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 66]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_67.R ----

analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 67]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_68.R ----

analyze_block_68 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 68]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_69.R ----

analyze_block_69 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 69]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_70.R ----

analyze_block_70 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 70]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_71.R ----

analyze_block_71 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 71]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_72.R ----

analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 72]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_73.R ----

analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 73]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_74.R ----

analyze_block_74 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 74]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_75.R ----

analyze_block_75 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 75]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_76.R ----

analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 76]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_77.R ----

analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 77]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_78.R ----

analyze_block_78 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 78]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_79.R ----

analyze_block_79 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 79]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_80.R ----

analyze_block_80 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 80]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_81.R ----

analyze_block_81 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 81]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_82.R ----

analyze_block_82 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 82]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_83.R ----

analyze_block_83 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 83]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_84.R ----

analyze_block_84 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 84]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_85.R ----

analyze_block_85 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 85]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_86.R ----

analyze_block_86 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 86]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_87.R ----

analyze_block_87 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 87]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_88.R ----

analyze_block_88 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 88]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_89.R ----

analyze_block_89 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 89]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_90.R ----

analyze_block_90 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 90]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_91.R ----

analyze_block_91 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 91]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_92.R ----

analyze_block_92 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 92]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_93.R ----

analyze_block_93 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 93]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_94.R ----

analyze_block_94 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 94]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_95.R ----

analyze_block_95 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 95]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_96.R ----

analyze_block_96 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 96]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_97.R ----

analyze_block_97 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 97]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_98.R ----

analyze_block_98 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 98]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_99.R ----

analyze_block_99 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 99]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_100.R ----

analyze_block_100 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 100]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_101.R ----

analyze_block_101 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 101]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_102.R ----

analyze_block_102 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 102]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_103.R ----

analyze_block_103 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 103]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_104.R ----

analyze_block_104 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 104]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_105.R ----

analyze_block_105 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 105]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_106.R ----

analyze_block_106 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 106]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_107.R ----

analyze_block_107 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 107]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_108.R ----

analyze_block_108 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 108]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_109.R ----

analyze_block_109 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 109]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_110.R ----

analyze_block_110 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 110]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_111.R ----

analyze_block_111 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 111]
  prp <- cnt / nrow(d)
  list(cnt = cnt, prp = prp)
}

# ---- analyze_block_112.R ----

analyze_block_112 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 112
