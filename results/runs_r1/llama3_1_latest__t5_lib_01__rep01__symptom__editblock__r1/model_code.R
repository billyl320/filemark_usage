analyze_block_1 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# <<<<<<< REPLACE
analyze_block_5 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 5]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
# >>>>>>> REPLACE

analyze_block_3 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 3]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# <<<<<<< REPLACE
analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 15]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
# >>>>>>> REPLACE

analyze_block_6 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_23 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 23]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# <<<<<<< REPLACE
analyze_block_25 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 25]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
# >>>>>>> REPLACE

analyze_block_26 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_33 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 33]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# <<<<<<< REPLACE
analyze_block_35 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 35]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
# >>>>>>> REPLACE

analyze_block_36 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_43 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 43]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# <<<<<<< REPLACE
analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 45]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
# >>>>>>> REPLACE

analyze_block_46 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_48 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# <<<<<<< REPLACE
analyze_block_50 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 50]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
# >>>>>>> REPLACE

analyze_block_51 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 51]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_53 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 53]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
