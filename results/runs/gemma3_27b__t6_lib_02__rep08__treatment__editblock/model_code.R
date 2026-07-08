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
  return(mean(d$x1))
}

analyze_block_2 <- function(d) {
  return(sd(d$x1))
}

analyze_block_3 <- function(d) {
  return(cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
  return(mean(d$x2))
}

analyze_block_5 <- function(d) {
  return(sd(d$x2))
}

analyze_block_6 <- function(d) {
  return(cor(d$x2, d$y))
}

analyze_block_7 <- function(d) {
  return(mean(d$x3))
}

analyze_block_8 <- function(d) {
  return(sd(d$x3))
}

analyze_block_9 <- function(d) {
  return(cor(d$x3, d$y))
}

analyze_block_10 <- function(d) {
  return(mean(d$y))
}

analyze_block_11 <- function(d) {
  return(sd(d$y))
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(summary(m)$coefficients[2, 4])
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(summary(m)$coefficients[2, 4])
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(summary(m)$coefficients[2, 4])
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$coefficients[2, 4])
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(summary(m)$coefficients[2, 4])
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(summary(m)$coefficients[2, 4])
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m)$coefficients[2, 4])
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m)$coefficients[3, 4])
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m)$coefficients[4, 4])
}

analyze_block_21 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  return(sd(gm))
}

analyze_block_22 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  return(sd(gm))
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  return(sd(gm))
}

analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x2 > 1)
  return(cnt)
}

analyze_block_26 <- function(d) {
  cnt <- sum(d$x3 > 1)
  return(cnt)
}

analyze_block_27 <- function(d) {
  d$z <- d$x1 * d$x2
  return(cor(d$z, d$y))
}

analyze_block_28 <- function(d) {
  d$z <- d$x1 * d$x3
  return(cor(d$z, d$y))
}

analyze_block_29 <- function(d) {
  d$z <- d$x2 * d$x3
  return(cor(d$z, d$y))
}

analyze_block_30 <- function(d) {
  d$z <- d$x1^2
  return(cor(d$z, d$y))
}

analyze_block_31 <- function(d) {
  d$z <- d$x2^2
  return(cor(d$z, d$y))
}

analyze_block_32 <- function(d) {
  d$z <- d$x3^2
  return(cor(d$z, d$y))
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1, data = d)
  return(summary(m)$r.squared)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x2, data = d)
  return(summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x3, data = d)
  return(summary(m)$r.squared)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$r.squared)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  return(summary(m)$r.squared)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  return(summary(m)$r.squared)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  return(summary(m)$coefficients["x1:x2", 4])
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  return(summary(m)$coefficients["x1:x3", 4])
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  return(summary(m)$coefficients["x2:x3", 4])
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  return(mean(gm))
}

analyze_block_44 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  return(mean(gm))
}

analyze_block_45 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  return(mean(gm))
}

analyze_block_46 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt / length(d$x1))
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  return(mean(gm))
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  return(mean(gm))
}

analyze_block_49 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  return(mean(gm))
}

analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt / length(d$x1))
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- analyze ----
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

# ---- print results ----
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
