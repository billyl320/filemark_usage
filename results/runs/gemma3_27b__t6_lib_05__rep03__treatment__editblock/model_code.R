# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$r.squared
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_7 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_8 <- function(d) {
  sd(d$x1)
}

analyze_block_9 <- function(d) {
  sd(d$x2)
}

analyze_block_10 <- function(d) {
  sd(d$x3)
}

analyze_block_11 <- function(d) {
  mean(d$x1)
}

analyze_block_12 <- function(d) {
  mean(d$x2)
}

analyze_block_13 <- function(d) {
  mean(d$x3)
}

analyze_block_14 <- function(d) {
  median(d$x1)
}

analyze_block_15 <- function(d) {
  median(d$x2)
}

analyze_block_16 <- function(d) {
  median(d$x3)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3,1]
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4,1]
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

analyze_block_27 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  sd(z)
}

analyze_block_28 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  sd(z)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$residuals[1]
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$residuals[length(m$residuals)]
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[1]
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[length(m$residuals)]
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$residuals[1]
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$residuals[length(m$residuals)]
}

analyze_block_35 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_36 <- function(d) {
  quantile(d$x1, 0.75)
}

analyze_block_37 <- function(d) {
  quantile(d$x2, 0.25)
}

analyze_block_38 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_39 <- function(d) {
  quantile(d$x3, 0.25)
}

analyze_block_40 <- function(d) {
  quantile(d$x3, 0.75)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$df.residual
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$df.residual
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$df.residual
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$sigma
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$sigma
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$sigma
}

analyze_block_47 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  cor(z, d$y)
}

analyze_block_48 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  cor(z, d$y)
}

analyze_block_49 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  cor(z, d$y)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  quantile(z, 0.25)
}

analyze_block_51 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  quantile(z, 0.75)
}

analyze_block_52 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  quantile(z, 0.25)
}

analyze_block_53 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  quantile(z, 0.75)
}

analyze_block_54 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  quantile(z, 0.25)
}

analyze_block_55 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  quantile(z, 0.75)
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$adj.r.squared
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$adj.r.squared
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$fstatistic[1]
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$fstatistic[2]
}

# ---- main ----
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
res51 <- analyze_block_51(d)
res52 <- analyze_block_52(d)
res53 <- analyze_block_53(d)
res54 <- analyze_block_54(d)
res55 <- analyze_block_55(d)
res56 <- analyze_block_56(d)
res57 <- analyze_block_57(d)
res58 <- analyze_block_58(d)
res59 <- analyze_block_59(d)
res60 <- analyze_block_60(d)

cat(res1, "\n")
cat(res2, "\n")
cat(res3, "\n")
cat(res4, "\n")
cat(res5, "\n")
cat(res6, "\n")
cat(res7, "\n")
cat(res8, "\n")
cat(res9, "\n")
cat(res10, "\n")
cat(res11, "\n")
cat(res12, "\n")
cat(res13, "\n")
cat(res14, "\n")
cat(res15, "\n")
cat(res16, "\n")
cat(res17, "\n")
cat(res18, "\n")
cat(res19, "\n")
cat(res20, "\n")
cat(res21, "\n")
cat(res22, "\n")
cat(res23, "\n")
cat(res24, "\n")
cat(res25, "\n")
cat(res26, "\n")
cat(res27, "\n")
cat(res28, "\n")
cat(res29, "\n")
cat(res30, "\n")
cat(res31, "\n")
cat(res32, "\n")
cat(res33, "\n")
cat(res34, "\n")
cat(res35, "\n")
cat(res36, "\n")
cat(res37, "\n")
cat(res38, "\n")
cat(res39, "\n")
cat(res40, "\n")
cat(res41, "\n")
cat(res42, "\n")
cat(res43, "\n")
cat(res44, "\n")
cat(res45, "\n")
cat(res46, "\n")
cat(res47, "\n")
cat(res48, "\n")
cat(res49, "\n")
cat(res50, "\n")
cat(res51, "\n")
cat(res52, "\n")
cat(res53, "\n")
cat(res54, "\n")
cat(res55, "\n")
cat(res56, "\n")
cat(res57, "\n")
cat(res58, "\n")
cat(res59, "\n")
cat(res60, "\n")
