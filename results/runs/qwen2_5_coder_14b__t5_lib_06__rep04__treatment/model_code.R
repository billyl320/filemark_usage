# ---- make_data.R ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analyze_block_1.R ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

# ---- analyze_block_2.R ----
analyze_block_2 <- function(d) {
  pred <- predict(m, newdata = d)
  plot(d$x1, pred, main = "Predicted vs. X1", xlab = "X1", ylab = "Predicted Y")
}

# ---- analyze_block_3.R ----
analyze_block_3 <- function(d) {
  resid <- residuals(m)
  hist(resid, main = "Residuals Histogram", xlab = "Residuals")
}

# ---- analyze_block_4.R ----
analyze_block_4 <- function(d) {
  plot(d$x2, d$y, main = "Y vs. X2", xlab = "X2", ylab = "Y")
}

# ---- analyze_block_5.R ----
analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

# ---- analyze_block_6.R ----
analyze_block_6 <- function(d) {
  cor(d$x2, d$y)
}

# ---- analyze_block_7.R ----
analyze_block_7 <- function(d) {
  summary(lm(y ~ x1 + g, data = d))
}

# ---- analyze_block_8.R ----
analyze_block_8 <- function(d) {
  summary(lm(y ~ x2 + g, data = d))
}

# ---- analyze_block_9.R ----
analyze_block_9 <- function(d) {
  anova(m)
}

# ---- analyze_block_10.R ----
analyze_block_10 <- function(d) {
  confint(m)
}

# ---- analyze_block_11.R ----
analyze_block_11 <- function(d) {
  vcov(m)
}

# ---- analyze_block_12.R ----
analyze_block_12 <- function(d) {
  influencePlot(m, main = "Influence Plot")
}

# ---- analyze_block_13.R ----
analyze_block_13 <- function(d) {
  cookd <- cooks.distance(m)
  plot(cookd, main = "Cook's Distances", ylab = "Cooks Distance")
}

# ---- analyze_block_14.R ----
analyze_block_14 <- function(d) {
  leverage <- hatvalues(m)
  plot(leverage, main = "Leverage Values", ylab = "Leverage")
}

# ---- analyze_block_15.R ----
analyze_block_15 <- function(d) {
  rstudent(m)
}

# ---- analyze_block_16.R ----
analyze_block_16 <- function(d) {
  dfbeta(m)
}

# ---- analyze_block_17.R ----
analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 17]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_18.R ----
analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 18]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_19.R ----
analyze_block_19 <- function(d) {
  z <- scale(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 20]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_21.R ----
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  pred <- predict(m, newdata = d)
  resid <- residuals(m)
  list(pred = pred, resid = resid)
}

# ---- analyze_block_22.R ----
analyze_block_22 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 22]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_23.R ----
analyze_block_23 <- function(d) {
  z <- scale(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_24.R ----
analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 24]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_25.R ----
analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 25]
  pred <- predict(m, newdata = d)
  resid <- residuals(m)
  list(pred = pred, resid = resid)
}

# ---- analyze_block_26.R ----
analyze_block_26 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 26]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_27.R ----
analyze_block_27 <- function(d) {
  z <- scale(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_28.R ----
analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 28]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 29]
  pred <- predict(m, newdata = d)
  resid <- residuals(m)
  list(pred = pred, resid = resid)
}

# ---- analyze_block_30.R ----
analyze_block_30 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 30]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_31.R ----
analyze_block_31 <- function(d) {
  z <- scale(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_32.R ----
analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 32]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_33.R ----
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  pred <- predict(m, newdata = d)
  resid <- residuals(m)
  list(pred = pred, resid = resid)
}

# ---- analyze_block_34.R ----
analyze_block_34 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 34]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_35.R ----
analyze_block_35 <- function(d) {
  z <- scale(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_36.R ----
analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 36]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- analyze_block_37.R ----
analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_38.R ----
analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 38]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  z <- scale(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_40.R ----
analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 40]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
