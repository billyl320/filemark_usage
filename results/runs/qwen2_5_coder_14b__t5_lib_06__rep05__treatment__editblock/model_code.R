# ---- make_data.R ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), n, replace = TRUE)
  y <- 3 + 2 * x1 + 4 * x2 + rnorm(n) # True model: y = 3 + 2*x1 + 4*x2 + noise
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analyze_block_1.R ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

# ---- analyze_block_2.R ----
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  predict(m, newdata = data.frame(x1 = c(0, 1), x2 = c(0, 1)))
}

# ---- analyze_block_3.R ----
analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 3]
  confint(m)
}

# ---- analyze_block_4.R ----
analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 4]
  anova(m)
}

# ---- analyze_block_5.R ----
analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 5]
  vcov(m)
}

# ---- analyze_block_6.R ----
analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 6]
  coef(m)
}

# ---- analyze_block_7.R ----
analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 7]
  residuals(m)
}

# ---- analyze_block_8.R ----
analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 8]
  fitted.values(m)
}

# ---- analyze_block_9.R ----
analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 9]
  rstandard(m)
}

# ---- analyze_block_10.R ----
analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 10]
  cooks.distance(m)
}

# ---- analyze_block_11.R ----
analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 11]
  influencePlot(m)
}

# ---- analyze_block_12.R ----
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 12]
  plot(m)
}

# ---- analyze_block_13.R ----
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 13]
  summary(lm(y ~ x1 + x2, data = d))
}

# ---- analyze_block_14.R ----
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 14]
  predict(m, newdata = data.frame(x1 = c(0, 1), x2 = c(0, 1)))
}

# ---- analyze_block_15.R ----
analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 15]
  confint(m)
}

# ---- analyze_block_16.R ----
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 16]
  anova(m)
}

# ---- analyze_block_17.R ----
analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 17]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_18.R ----
analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 18]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_19.R ----
analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 19]
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 20]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_21.R ----
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 21]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_22.R ----
analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 22]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_23.R ----
analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 23]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_24.R ----
analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 24]
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_25.R ----
analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 25]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_26.R ----
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 26]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_27.R ----
analyze_block_27 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 27]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_28.R ----
analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 28]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 29]
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_30.R ----
analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 30]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_31.R ----
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 31]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_32.R ----
analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 32]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_33.R ----
analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 33]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_34.R ----
analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 34]
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_35.R ----
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 35]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_36.R ----
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 36]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_37.R ----
analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 37]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_38.R ----
analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 38]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 39]
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_40.R ----
analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 40]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
