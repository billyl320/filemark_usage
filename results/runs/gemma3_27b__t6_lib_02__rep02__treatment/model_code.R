# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  d <- data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
  return(d)
}

analyze_block_1 <- function(d) {
  return(summary(d))
}

analyze_block_2 <- function(d) {
  return(cor(d[, c("x1", "x2", "x3", "y")]))
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(summary(m))
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(summary(m))
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(summary(m))
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(summary(m))
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(summary(m))
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m))
}

analyze_block_10 <- function(d) {
  return(hist(d$x1))
}

analyze_block_11 <- function(d) {
  return(hist(d$x2))
}

analyze_block_12 <- function(d) {
  return(hist(d$x3))
}

analyze_block_13 <- function(d) {
  return(hist(d$y))
}

analyze_block_14 <- function(d) {
  return(plot(d$x1, d$y))
}

analyze_block_15 <- function(d) {
  return(plot(d$x2, d$y))
}

analyze_block_16 <- function(d) {
  return(plot(d$x3, d$y))
}

analyze_block_17 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  return(gm)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  return(gm)
}

analyze_block_19 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  return(gm)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(coef(m))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(coef(m))
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(coef(m))
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(coef(m))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(coef(m))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(coef(m))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(coef(m))
}

analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_28 <- function(d) {
  cnt <- sum(d$x2 > 1)
  return(cnt)
}

analyze_block_29 <- function(d) {
  cnt <- sum(d$x3 > 1)
  return(cnt)
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$y > 1)
  return(cnt)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(anova(m))
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(anova(m))
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(anova(m))
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(anova(m))
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(anova(m))
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(anova(m))
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(anova(m))
}

analyze_block_38 <- function(d) {
  return(sd(d$x1))
}

analyze_block_39 <- function(d) {
  return(sd(d$x2))
}

analyze_block_40 <- function(d) {
  return(sd(d$x3))
}

analyze_block_41 <- function(d) {
  return(sd(d$y))
}

analyze_block_42 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  return(gm)
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  return(gm)
}

analyze_block_44 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  return(gm)
}

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_46 <- function(d) {
  cnt <- sum(d$x2 > 1)
  return(cnt)
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  return(gm)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  return(gm)
}

analyze_block_49 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  return(gm)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(summary(m))
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(summary(m))
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(summary(m))
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(summary(m))
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(summary(m))
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m))
}

analyze_block_57 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_58 <- function(d) {
  cnt <- sum(d$x2 > 1)
  return(cnt)
}

analyze_block_59 <- function(d) {
  cnt <- sum(d$x3 > 1)
  return(cnt)
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(coef(m))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Corrected code with changes based on feedback
analyze_block_3 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(summary(m))
}

analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  return(gm)
}

analyze_block_63 <- function(d) {
  mu <- mean(d$x3)
  return(mu)
}
