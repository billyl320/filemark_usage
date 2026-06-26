# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  d <- data.frame(x1, x2, x3, y)
  return(d)
}

analyze_block_1 <- function(d) {
  return(summary(d$y))
}

analyze_block_2 <- function(d) {
  return(sd(d$y))
}

analyze_block_3 <- function(d) {
  return(cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
  return(cor(d$x2, d$y))
}

analyze_block_5 <- function(d) {
  return(cor(d$x3, d$y))
}

analyze_block_6 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_7 <- function(d) {
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_8 <- function(d) {
  return(summary(lm(y ~ x3, data = d)))
}

analyze_block_9 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_10 <- function(d) {
  return(summary(lm(y ~ x1 + x3, data = d)))
}

analyze_block_11 <- function(d) {
  return(summary(lm(y ~ x2 + x3, data = d)))
}

analyze_block_12 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_13 <- function(d) {
  return(mean(d$x1))
}

analyze_block_14 <- function(d) {
  return(mean(d$x2))
}

analyze_block_15 <- function(d) {
  return(mean(d$x3))
}

analyze_block_16 <- function(d) {
  return(sd(d$x1))
}

analyze_block_17 <- function(d) {
  return(sd(d$x2))
}

analyze_block_18 <- function(d) {
  return(sd(d$x3))
}

analyze_block_19 <- function(d) {
  return(quantile(d$y, 0.25))
}

analyze_block_20 <- function(d) {
  return(quantile(d$y, 0.75))
}

analyze_block_21 <- function(d) {
  return(table(d$x1 > 0))
}

analyze_block_22 <- function(d) {
  return(table(d$x2 > 0))
}

analyze_block_23 <- function(d) {
  return(table(d$x3 > 0))
}

analyze_block_24 <- function(d) {
  return(table(d$y > 0))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1, data = d)            # [block 20]
  return(summary(m))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(summary(m))
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(summary(m))
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(summary(m))
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(summary(m))
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m))
}

analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 29]
  return(cnt)
}

analyze_block_33 <- function(d) {
  cnt <- sum(d$x2 > 1)
  return(cnt)
}

analyze_block_34 <- function(d) {
  cnt <- sum(d$x3 > 1)
  return(cnt)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$y > 1)
  return(cnt)
}

analyze_block_36 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)       # [block 47]
  return(gm)
}

analyze_block_37 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  return(gm)
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  return(gm)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(coef(m))
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(coef(m))
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(coef(m))
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(coef(m))
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(coef(m))
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(coef(m))
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(coef(m))
}

analyze_block_46 <- function(d) {
  mu <- mean(d$x1)                     # [block 61]
  return(mu)
}

analyze_block_47 <- function(d) {
  mu <- mean(d$x2)
  return(mu)
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

analyze_block_49 <- function(d) {
  mu <- mean(d$y)
  return(mu)
}

analyze_block_50 <- function(d) {
  sd_x1 <- sd(d$x1)
  return(sd_x1)
}

analyze_block_51 <- function(d) {
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

analyze_block_52 <- function(d) {
  sd_x3 <- sd(d$x3)
  return(sd_x3)
}

analyze_block_53 <- function(d) {
  sd_y <- sd(d$y)
  return(sd_y)
}

analyze_block_54 <- function(d) {
  return(summary(d$x1))
}

analyze_block_55 <- function(d) {
  return(summary(d$x2))
}

analyze_block_56 <- function(d) {
  return(summary(d$x3))
}

analyze_block_57 <- function(d) {
  return(summary(d$y))
}

analyze_block_58 <- function(d) {
  return(hist(d$x1))
}

analyze_block_59 <- function(d) {
  return(hist(d$x2))
}

analyze_block_60 <- function(d) {
  return(hist(d$x3))
}

analyze_block_61 <- function(d) {
  return(hist(d$y))
}

analyze_block_62 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 29]
  return(cnt)
}

analyze_block_63 <- function(d) {
  cnt <- sum(d$x2 > 1)
  return(cnt)
}

analyze_block_64 <- function(d) {
  cnt <- sum(d$x3 > 1)
  return(cnt)
}

analyze_block_65 <- function(d) {
  cnt <- sum(d$y > 1)
  return(cnt)
}

analyze_block_66 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)       # [block 47]
  return(gm)
}

analyze_block_67 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  return(gm)
}

analyze_block_68 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  return(gm)
}

analyze_block_69 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(coef(m))
}

analyze_block_70 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(coef(m))
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(coef(m))
}

analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(coef(m))
}

analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(coef(m))
}

analyze_block_74 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(coef(m))
}

analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(coef(m))
}

analyze_block_76 <- function(d) {
  mu <- mean(d$x1)                     # [block 61]
  return(mu)
}

analyze_block_77 <- function(d) {
  mu <- mean(d$x2)
  return(mu)
}

analyze_block_78 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

analyze_block_79 <- function(d) {
  mu <- mean(d$y)
  return(mu)
}

analyze_block_80 <- function(d) {
  sd_x1 <- sd(d$x1)
  return(sd_x1)
}

analyze_block_81 <- function(d) {
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

analyze_block_82 <- function(d) {
  sd_x3 <- sd(d$x3)
  return(sd_x3)
}

analyze_block_83 <- function(d) {
  sd_y <- sd(d$y)
  return(sd_y)
}

analyze_block_84 <- function(d) {
  return(summary(d$x1))
}

analyze_block_85 <- function(d) {
  return(summary(d$x2))
}

analyze_block_86 <- function(d) {
  return(summary(d$x3))
}

analyze_block_87 <- function(d) {
  return(summary(d$y))
}

analyze_block_88 <- function(d) {
  return(hist(d$x1))
}

analyze_block_89 <- function(d) {
  return(hist(d$x2))
}

analyze_block_90 <- function(d) {
  return(hist(d$x3))
}

analyze_block_91 <- function(d) {
  return(hist(d$y))
}

# ---- main ----
d <- make_data()

# Example usage:
# result <- analyze_block_1(d)
# print(result)
