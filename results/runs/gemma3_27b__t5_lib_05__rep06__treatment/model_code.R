# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 3*x2 - 1*x3 + rnorm(n, 0, 2)
  d <- data.frame(y, x1, x2, x3)
  return(d)
}

analyze_block_1 <- function(d) {
  return(summary(d))
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  return(summary(m))
}

analyze_block_3 <- function(d) {
  return(cor(d[, c("x1", "x2", "y")]))
}

analyze_block_4 <- function(d) {
  return(table(d$x1 > 0))
}

analyze_block_5 <- function(d) {
  return(mean(d$y))
}

analyze_block_6 <- function(d) {
  return(sd(d$y))
}

analyze_block_7 <- function(d) {
  return(quantile(d$y, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_8 <- function(d) {
  return(hist(d$y, breaks = 10))
}

analyze_block_9 <- function(d) {
  return(plot(d$x1, d$y))
}

analyze_block_10 <- function(d) {
  return(boxplot(y ~ x1, data = d))
}

analyze_block_11 <- function(d) {
  return(pairs(d[, c("x1", "x2", "y")]))
}

analyze_block_12 <- function(d) {
  return(nrow(d))
}

analyze_block_13 <- function(d) {
  return(ncol(d))
}

analyze_block_14 <- function(d) {
  return(colnames(d))
}

analyze_block_15 <- function(d) {
  return(str(d))
}

analyze_block_16 <- function(d) {
  return(head(d))
}

analyze_block_17 <- function(d) {
  return(tail(d))
}

analyze_block_18 <- function(d) {
  return(d$y[1:5])
}

analyze_block_19 <- function(d) {
  return(d$x1[1:5])
}

analyze_block_20 <- function(d) {
  return(d$x2[1:5])
}

analyze_block_21 <- function(d) {
  return(d$x3[1:5])
}

analyze_block_22 <- function(d) {
  return(d[1:5, ])
}

analyze_block_23 <- function(d) {
  return(d[1:10, ])
}

analyze_block_24 <- function(d) {
  return(d[d$x1 > 0, ])
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_26 <- function(d) {
  return(sum(is.na(d$x3)))
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(coef(m))
}

analyze_block_28 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d))$r.squared)
}

analyze_block_29 <- function(d) {
  return(anova(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 30]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_31 <- function(d) {
  return(sum(d$x1 > 1))
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(predict(m, newdata = d[1:5, ]))
}

analyze_block_33 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  return(sd(d$x3, na.rm = TRUE))
}

analyze_block_35 <- function(d) {
  return(quantile(d$x3, probs = c(0.25, 0.5, 0.75), na.rm = TRUE))
}

analyze_block_36 <- function(d) {
  return(hist(d$x3, breaks = 10, na.rm = TRUE))
}

analyze_block_37 <- function(d) {
  return(plot(d$x2, d$y))
}

analyze_block_38 <- function(d) {
  return(boxplot(y ~ x2, data = d))
}

analyze_block_39 <- function(d) {
  return(pairs(d[, c("x2", "x3", "y")]))
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 40]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_41 <- function(d) {
  return(sum(d$x2 < -1))
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(residuals(m))
}

analyze_block_43 <- function(d) {
  return(mean(d$y, na.rm = TRUE))
}

analyze_block_44 <- function(d) {
  return(sd(d$y, na.rm = TRUE))
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 45]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_46 <- function(d) {
  return(sum(d$x3 == 0))
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(confint(m))
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sdv, range = rng))
}

analyze_block_49 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  counts <- table(d$x1)
  return(list(group_means = gm, counts = counts))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

analyze_block_51 <- function(d) {
  return(sum(d$x2 > 2))
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(R2(m))
}

analyze_block_53 <- function(d) {
  return(mean(d$x1, na.rm = TRUE))
}

analyze_block_54 <- function(d) {
  return(sd(d$x1, na.rm = TRUE))
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 55]
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sd = sdz, mean = mnz))
}

# ---- main ----

set.seed(123)
d <- make_data()

# Example calls (uncomment to run)
# print(analyze_block_1(d))
# print(analyze_block_2(d))
# print(analyze_block_25(d))
# print(analyze_block_48(d))
# print(analyze_block_50(d))
