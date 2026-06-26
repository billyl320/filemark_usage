# ---- data generation ----
make_data <- function() {
  set.seed(123)
  x1 <- rnorm(100)
  x2 <- rnorm(100)
  y <- 2 * x1 + 3 * x2 + rnorm(100)
  g <- sample(letters[1:3], 100, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  cor(d$x1, d$y)                           # [block 2]
}

analyze_block_3 <- function(d) {
  var(d$y)                                 # [block 3]
}

analyze_block_4 <- function(d) {
  mean(d$x1)                               # [block 4]
}

analyze_block_5 <- function(d) {
  sd(d$x2)                                 # [block 5]
}

analyze_block_6 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.75))      # [block 6]
}

analyze_block_7 <- function(d) {
  range(d$x1)                              # [block 7]
}

analyze_block_8 <- function(d) {
  sum(d$x1 > 1)                            # [block 8]
}

analyze_block_9 <- function(d) {
  mean(d$y[d$g == "a"])                    # [block 9]
}

analyze_block_10 <- function(d) {
  sd(d$y[d$g == "b"])                      # [block 10]
}

analyze_block_11 <- function(d) {
  cor(d$x1, d$x2)                          # [block 11]
}

analyze_block_12 <- function(d) {
  mean(d$y[d$g == "c"])                    # [block 12]
}

analyze_block_13 <- function(d) {
  sd(d$y[d$g == "a"])                      # [block 13]
}

analyze_block_14 <- function(d) {
  cor(d$x2, d$y)                          # [block 14]
}

analyze_block_15 <- function(d) {
  mean(d$x1[d$g == "b"])                    # [block 15]
}

analyze_block_16 <- function(d) {
  sd(d$x1[d$g == "c"])                      # [block 16]
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)            # [block 17]
  sigma <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sigma = sigma)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 18]
  gs <- table(d$g)
  list(gm = gm, gs = gs)
}

analyze_block_19 <- function(d) {
  z <- scale(d$x1)                         # [block 19]
  list(mean(z), sd(z))
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                      # [block 20]
  cnt
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 21]
  summary(m)
}

analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)            # [block 22]
  sigma <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sigma = sigma)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 23]
  gs <- table(d$g)
  list(gm = gm, gs = gs)
}

analyze_block_24 <- function(d) {
  z <- scale(d$x1)                         # [block 24]
  list(mean(z), sd(z))
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                      # [block 25]
  cnt
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 26]
  summary(m)
}

analyze_block_27 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)            # [block 27]
  sigma <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sigma = sigma)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 28]
  gs <- table(d$g)
  list(gm = gm, gs = gs)
}

analyze_block_29 <- function(d) {
  z <- scale(d$x1)                         # [block 29]
  list(mean(z), sd(z))
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                      # [block 30]
  cnt
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 31]
  summary(m)
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)            # [block 32]
  sigma <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sigma = sigma)
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 33]
  gs <- table(d$g)
  list(gm = gm, gs = gs)
}

analyze_block_34 <- function(d) {
  z <- scale(d$x1)                         # [block 34]
  list(mean(z), sd(z))
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                      # [block 35]
  cnt
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 36]
  summary(m)
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)            # [block 37]
  sigma <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sigma = sigma)
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 38]
  gs <- table(d$g)
  list(gm = gm, gs = gs)
}

analyze_block_39 <- function(d) {
  z <- scale(d$x1)                         # [block 39]
  list(mean(z), sd(z))
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                      # [block 40]
  cnt
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 41]
  summary(m)
}

analyze_block_42 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)            # [block 42]
  sigma <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sigma = sigma)
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 43]
  gs <- table(d$g)
  list(gm = gm, gs = gs)
}

analyze_block_44 <- function(d) {
  z <- scale(d$x1)                         # [block 44]
  list(mean(z), sd(z))
}

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1)                      # [block 45]
  cnt
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 46]
  summary(m)
}

analyze_block_47 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)            # [block 47]
  sigma <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sigma = sigma)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)              # [block 48]
  gs <- table(d$g)
  list(gm = gm, gs = gs)
}

analyze_block_49 <- function(d) {
  z <- scale(d$x1)                         # [block 49]
  list(mean(z), sd(z))
}

analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 1)                      # [block 50]
  cnt
}

# ---- driver code ----
set.seed(123)
d <- make_data()

res1 <- analyze_block_1(d)
res2 <- analyze_block_2(d)
res3 <- analyze_block_3(d)
res4 <- analyze_block_4(d)
res5 <- analyze_block_5(d)
res6 <- analyze_block_6(d)
res7 <- analyze_block_7(d)
res8 <- analyze_block_8(d)
res9 <- analyze_block_9(d)
res10 <- analyze_block_10(d)
res11 <- analyze_block_11(d)
res12 <- analyze_block_12(d)
res13 <- analyze_block_13(d)
res14 <- analyze_block_14(d)
res15 <- analyze_block_15(d)
res16 <- analyze_block_16(d)
res17 <- analyze_block_17(d)
res18 <- analyze_block_18(d)
res19 <- analyze_block_19(d)
res20 <- analyze_block_20(d)
res21 <- analyze_block_21(d)
res22 <- analyze_block_22(d)
res23 <- analyze_block_23(d)
res24 <- analyze_block_24(d)
res25 <- analyze_block_25(d)
res26 <- analyze_block_26(d)
res27 <- analyze_block_27(d)
res28 <- analyze_block_28(d)
res29 <- analyze_block_29(d)
res30 <- analyze_block_30(d)
res31 <- analyze_block_31(d)
res32 <- analyze_block_32(d)
res33 <- analyze_block_33(d)
res34 <- analyze_block_34(d)
res35 <- analyze_block_35(d)
res36 <- analyze_block_36(d)
res37 <- analyze_block_37(d)
res38 <- analyze_block_38(d)
res39 <- analyze_block_39(d)
res40 <- analyze_block_40(d)
res41 <- analyze_block_41(d)
res42 <- analyze_block_42(d)
res43 <- analyze_block_43(d)
res44 <- analyze_block_44(d)
res45 <- analyze_block_45(d)
res46 <- analyze_block_46(d)
res47 <- analyze_block_47(d)
res48 <- analyze_block_48(d)
res49 <- analyze_block_49(d)
res50 <- analyze_block_50(d)

# Print results
print(res1)
print(res2)
print(res3)
print(res4)
print(res5)
print(res6)
print(res7)
print(res8)
print(res9)
print(res10)
print(res11)
print(res12)
print(res13)
print(res14)
print(res15)
print(res16)
print(res17)
print(res18)
print(res19)
print(res20)
print(res21)
print(res22)
print(res23)
print(res24)
print(res25)
print(res26)
print(res27)
print(res28)
print(res29)
print(res30)
print(res31)
print(res32)
print(res33)
print(res34)
print(res35)
print(res36)
print(res37)
print(res38)
print(res39)
print(res40)
print(res41)
print(res42)
print(res43)
print(res44)
print(res45)
print(res46)
print(res47)
print(res48)
print(res49)
print(res50)
