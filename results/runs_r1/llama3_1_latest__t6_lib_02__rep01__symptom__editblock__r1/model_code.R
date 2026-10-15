# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_02/seed.R`
Exported: deterministic (generated)


analyze_block_5 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 5]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_20 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_30 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_35 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 35]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_40 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 40]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_45 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 45]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_50 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 50]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_55 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 55]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_60 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 60]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_65 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 65]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_70 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 70]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_75 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 75]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_80 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 80]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_85 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 85]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_90 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 90]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_95 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 95]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}


analyze_block_4 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 4]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_29 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 29]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_34 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 34]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_39 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 39]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_44 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 44]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_49 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 49]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_54 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 54]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_59 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 59]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_64 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 64]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_69 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 69]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}


analyze_block_47 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 47]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_62 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 62]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_67 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 67]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_72 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 72]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_77 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 77]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_82 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 82]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_87 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 87]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_92 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 92]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}


analyze_block_61 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 61]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_71 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 71]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_76 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 76]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_81 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 81]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_86 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 86]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_91 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 91]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
