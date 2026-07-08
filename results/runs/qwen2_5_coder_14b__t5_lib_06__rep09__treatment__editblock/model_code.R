# ---- make_data.R ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(letters[1:3], n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analyze_block_1.R ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)    # [block 1]
  summary(m)
}

# ---- analyze_block_2.R ----
analyze_block_2 <- function(d) {
  pred <- predict(lm(y ~ x1 + x2, data = d), newdata = d)
  plot(d$x1, d$y, main = "Actual vs Predicted", xlab = "x1", ylab = "y")
  points(d$x1, pred, col = "red", pch = 16)
}

# ---- analyze_block_3.R ----
analyze_block_3 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of x2 vs y", xlab = "x2", ylab = "y")
}

# ---- analyze_block_4.R ----
analyze_block_4 <- function(d) {
  hist(d$y, breaks = 10, main = "Histogram of y", xlab = "y")
}

# ---- analyze_block_5.R ----
analyze_block_5 <- function(d) {
  boxplot(y ~ g, data = d, main = "Boxplot of y by group", xlab = "Group", ylab = "y")
}

# ---- analyze_block_6.R ----
analyze_block_6 <- function(d) {
  summary(lm(y ~ x1 + x2 + g, data = d))
}

# ---- analyze_block_7.R ----
analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
  summary(m)
}

# ---- analyze_block_8.R ----
analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
  summary(m)
}

# ---- analyze_block_9.R ----
analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1:x2, data = d)
  summary(m)
}

# ---- analyze_block_10.R ----
analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d)
  summary(m)
}

# ---- analyze_block_11.R ----
analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + x1:x2, data = d)
  summary(m)
}

# ---- analyze_block_12.R ----
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + x1:x2 + g, data = d)
  summary(m)
}

# ---- analyze_block_13.R ----
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + x1:x2 + g + I(g^2), data = d)
  summary(m)
}

# ---- analyze_block_14.R ----
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + x1:x2 + g + I(g^2), data = d)
  summary(m)
}

# ---- analyze_block_15.R ----
analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + x1:x2 + g + I(g^2), data = d)
  summary(m)
}

# ---- analyze_block_16.R ----
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + x1:x2 + g + I(g^2), data = d)
  summary(m)
}

# ---- analyze_block_17.R ----
analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 17]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

# ---- analyze_block_18.R ----
analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 18]
  counts <- table(d$g)
  data.frame(group = names(gm), mean_y = gm, count = as.numeric(counts))
}

# ---- analyze_block_19.R ----
analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 19]
  hist(z, breaks = 30, main = "Histogram of z-scores", xlab = "z-scores")
}

# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 20]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ---- analyze_block_21.R ----
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 21]
  pred <- predict(m, newdata = d)
  plot(d$x1, d$y, main = "Actual vs Predicted", xlab = "x1", ylab = "y")
  points(d$x1, pred, col = "red", pch = 16)
}

# ---- analyze_block_22.R ----
analyze_block_22 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 22]
  counts <- table(d$g)
  data.frame(group = names(gm), mean_y = gm, count = as.numeric(counts))
}

# ---- analyze_block_23.R ----
analyze_block_23 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 23]
  hist(z, breaks = 30, main = "Histogram of z-scores", xlab = "z-scores")
}

# ---- analyze_block_24.R ----
analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 24]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ---- analyze_block_25.R ----
analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 25]
  pred <- predict(m, newdata = d)
  plot(d$x1, d$y, main = "Actual vs Predicted", xlab = "x1", ylab = "y")
  points(d$x1, pred, col = "red", pch = 16)
}

# ---- analyze_block_26.R ----
analyze_block_26 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 26]
  counts <- table(d$g)
  data.frame(group = names(gm), mean_y = gm, count = as.numeric(counts))
}

# ---- analyze_block_27.R ----
analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 27]
  hist(z, breaks = 30, main = "Histogram of z-scores", xlab = "z-scores")
}

# ---- analyze_block_28.R ----
analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 28]
  counts <- table(d$g)
  data.frame(group = names(gm), mean_y = gm, count = as.numeric(counts))
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 29]
  hist(z, breaks = 30, main = "Histogram of z-scores", xlab = "z-scores")
}

# ---- analyze_block_30.R ----
analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 30]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ---- analyze_block_31.R ----
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 31]
  pred <- predict(m, newdata = d)
  plot(d$x1, d$y, main = "Actual vs Predicted", xlab = "x1", ylab = "y")
  points(d$x1, pred, col = "red", pch = 16)
}

# ---- analyze_block_32.R ----
analyze_block_32 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 32]
  counts <- table(d$g)
  data.frame(group = names(gm), mean_y = gm, count = as.numeric(counts))
}

# ---- analyze_block_33.R ----
analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 33]
  hist(z, breaks = 30, main = "Histogram of z-scores", xlab = "z-scores")
}

# ---- analyze_block_34.R ----
analyze_block_34 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 34]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ---- analyze_block_35.R ----
analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 35]
  pred <- predict(m, newdata = d)
  plot(d$x1, d$y, main = "Actual vs Predicted", xlab = "x1", ylab = "y")
  points(d$x1, pred, col = "red", pch = 16)
}

# ---- analyze_block_36.R ----
analyze_block_36 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 36]
  counts <- table(d$g)
  data.frame(group = names(gm), mean_y = gm, count = as.numeric(counts))
}

# ---- analyze_block_37.R ----
analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 37]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

# ---- analyze_block_38.R ----
analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)        # [block 38]
  counts <- table(d$g)
  data.frame(group = names(gm), mean_y = gm, count = as.numeric(counts))
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 39]
  hist(z, breaks = 30, main = "Histogram of z-scores", xlab = "z-scores")
}

# ---- analyze_block_40.R ----
analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                # [block 40]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ---- seed.R ----
set.seed(42)

# ---- driver.R ----
d <- make_data()
analyze_block_1(d)
analyze_block_2(d)
analyze_block_3(d)
analyze_block_4(d)
analyze_block_5(d)
analyze_block_6(d)
analyze_block_7(d)
analyze_block_8(d)
analyze_block_9(d)
analyze_block_10(d)
analyze_block_11(d)
analyze_block_12(d)
analyze_block_13(d)
analyze_block_14(d)
analyze_block_15(d)
analyze_block_16(d)
analyze_block_17(d)
analyze_block_18(d)
analyze_block_19(d)
analyze_block_20(d)
analyze_block_21(d)
analyze_block_22(d)
analyze_block_23(d)
analyze_block_24(d)
analyze_block_25(d)
analyze_block_26(d)
analyze_block_27(d)
analyze_block_28(d)
analyze_block_29(d)
analyze_block_30(d)
analyze_block_31(d)
analyze_block_32(d)
analyze_block_33(d)
analyze_block_34(d)
analyze_block_35(d)
analyze_block_36(d)
analyze_block_37(d)
analyze_block_38(d)
analyze_block_39(d)
analyze_block_40(d)
