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
  return(range(d$y))
}

analyze_block_7 <- function(d) {
  return(quantile(d$y, probs = c(0.25, 0.75)))
}

analyze_block_8 <- function(d) {
  return(table(cut(d$x1, breaks = 4)))
}

analyze_block_9 <- function(d) {
  return(table(cut(d$x2, breaks = 4)))
}

analyze_block_10 <- function(d) {
  return(table(cut(d$x3, breaks = 4)))
}

analyze_block_11 <- function(d) {
  m <- lm(d$y ~ d$x1)
  return(summary(m)$coefficients)
}

analyze_block_12 <- function(d) {
  m <- lm(d$y ~ d$x2)
  return(summary(m)$coefficients)
}

analyze_block_13 <- function(d) {
  m <- lm(d$y ~ d$x3)
  return(summary(m)$coefficients)
}

analyze_block_14 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  return(summary(m)$coefficients)
}

analyze_block_15 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3)
  return(summary(m)$coefficients)
}

analyze_block_16 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3)
  return(summary(m)$coefficients)
}

analyze_block_17 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  return(summary(m)$coefficients)
}

analyze_block_18 <- function(d) {
  return(nrow(d))
}

analyze_block_19 <- function(d) {
  return(ncol(d))
}

analyze_block_20 <- function(d) {
  return(names(d))
}

analyze_block_21 <- function(d) {
  return(head(d))
}

analyze_block_22 <- function(d) {
  return(tail(d))
}

analyze_block_23 <- function(d) {
  return(d[1:10, ])
}

analyze_block_24 <- function(d) {
  return(d[91:100, ])
}

analyze_block_25 <- function(d) {
  return(d$x1[d$x1 > 0])
}

analyze_block_26 <- function(d) {
  return(d$x2[d$x2 < 0])
}

analyze_block_27 <- function(d) {
  return(d$x3[d$x3 > 0])
}

analyze_block_28 <- function(d) {
  return(d$y[d$y < 0])
}

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x2 > 1)
  return(cnt)
}

analyze_block_31 <- function(d) {
  cnt <- sum(d$x3 > 1)
  return(cnt)
}

analyze_block_32 <- function(d) {
  cnt <- sum(d$y > 1)
  return(cnt)
}

analyze_block_33 <- function(d) {
  return(mean(d$x1))
}

analyze_block_34 <- function(d) {
  return(mean(d$x2))
}

analyze_block_35 <- function(d) {
  return(mean(d$x3))
}

analyze_block_36 <- function(d) {
  return(mean(d$y))
}

analyze_block_37 <- function(d) {
  return(median(d$x1))
}

analyze_block_38 <- function(d) {
  return(median(d$x2))
}

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

analyze_block_40 <- function(d) {
  return(median(d$x3))
}

analyze_block_41 <- function(d) {
  return(median(d$y))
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
  gm <- tapply(d$y, d$x1, median)
  return(gm)
}

analyze_block_46 <- function(d) {
  gm <- tapply(d$y, d$x2, median)
  return(gm)
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

analyze_block_48 <- function(d) {
  return(sd(d$x1))
}

analyze_block_49 <- function(d) {
  return(sd(d$x2))
}

analyze_block_50 <- function(d) {
  return(sd(d$x3))
}

analyze_block_51 <- function(d) {
  return(sd(d$y))
}

analyze_block_52 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  return(mu)
}

analyze_block_53 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  return(mu)
}

analyze_block_54 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

analyze_block_55 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  return(mu)
}

analyze_block_56 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  return(mu)
}

analyze_block_57 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  return(mu)
}

analyze_block_58 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

analyze_block_59 <- function(d) {
  mu <- mean(d$y, na.rm = TRUE)
  return(mu)
}

analyze_block_60 <- function(d) {
  return(min(d$x1))
}

analyze_block_61 <- function(d) {
  return(min(d$x2))
}

analyze_block_62 <- function(d) {
  return(min(d$x3))
}

analyze_block_63 <- function(d) {
  return(min(d$y))
}

analyze_block_64 <- function(d) {
  return(max(d$x1))
}

analyze_block_65 <- function(d) {
  return(max(d$x2))
}

analyze_block_66 <- function(d) {
  return(max(d$x3))
}

analyze_block_67 <- function(d) {
  return(max(d$y))
}

analyze_block_68 <- function(d) {
  m <- lm(d$y ~ d$x1)
  return(summary(m)$r.squared)
}

analyze_block_69 <- function(d) {
  m <- lm(d$y ~ d$x2)
  return(summary(m)$r.squared)
}

analyze_block_70 <- function(d) {
  m <- lm(d$y ~ d$x3)
  return(summary(m)$r.squared)
}

analyze_block_71 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  return(summary(m)$r.squared)
}

analyze_block_72 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3)
  return(summary(m)$r.squared)
}

analyze_block_73 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3)
  return(summary(m)$r.squared)
}

analyze_block_74 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  return(summary(m)$r.squared)
}

analyze_block_75 <- function(d) {
  return(nrow(d[d$x1 > 0, ]))
}

analyze_block_76 <- function(d) {
  return(nrow(d[d$x2 > 0, ]))
}

analyze_block_77 <- function(d) {
  return(nrow(d[d$x3 > 0, ]))
}

analyze_block_78 <- function(d) {
  return(nrow(d[d$y > 0, ]))
}

analyze_block_79 <- function(d) {
  return(nrow(d[d$x1 < 0, ]))
}

analyze_block_80 <- function(d) {
  return(nrow(d[d$x2 < 0, ]))
}

analyze_block_81 <- function(d) {
  return(nrow(d[d$x3 < 0, ]))
}

analyze_block_82 <- function(d) {
  return(nrow(d[d$y < 0, ]))
}

analyze_block_83 <- function(d) {
  return(quantile(d$x1, probs = c(0.25, 0.75)))
}

analyze_block_84 <- function(d) {
  return(quantile(d$x2, probs = c(0.25, 0.75)))
}

analyze_block_85 <- function(d) {
  return(quantile(d$x3, probs = c(0.25, 0.75)))
}

analyze_block_86 <- function(d) {
  return(quantile(d$y, probs = c(0.25, 0.75)))
}

analyze_block_87 <- function(d) {
  return(summary(lm(d$x1 ~ d$y)))
}

analyze_block_88 <- function(d) {
  return(summary(lm(d$x2 ~ d$y)))
}

analyze_block_89 <- function(d) {
  return(summary(lm(d$x3 ~ d$y)))
}

analyze_block_90 <- function(d) {
  return(summary(lm(d$y ~ d$x1 + d$x2 + d$x3)))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Example usage:
result1 <- analyze_block_1(d)
print(result1)

result2 <- analyze_block_2(d)
print(result2)

result3 <- analyze_block_3(d)
print(result3)

result4 <- analyze_block_4(d)
print(result4)

result5 <- analyze_block_5(d)
print(result5)

result6 <- analyze_block_6(d)
print(result6)

result7 <- analyze_block_7(d)
print(result7)

result8 <- analyze_block_8(d)
print(result8)

result9 <- analyze_block_9(d)
print(result9)

result10 <- analyze_block_10(d)
print(result10)

result11 <- analyze_block_11(d)
print(result11)

result12 <- analyze_block_12(d)
print(result12)

result13 <- analyze_block_13(d)
print(result13)

result14 <- analyze_block_14(d)
print(result14)

result15 <- analyze_block_15(d)
print(result15)

result16 <- analyze_block_16(d)
print(result16)

result17 <- analyze_block_17(d)
print(result17)

result18 <- analyze_block_18(d)
print(result18)

result19 <- analyze_block_19(d)
print(result19)

result20 <- analyze_block_20(d)
print(result20)

result21 <- analyze_block_21(d)
print(result21)

result22 <- analyze_block_22(d)
print(result22)

result23 <- analyze_block_23(d)
print(result23)

result24 <- analyze_block_24(d)
print(result24)

result25 <- analyze_block_25(d)
print(result25)

result26 <- analyze_block_26(d)
print(result26)

result27 <- analyze_block_27(d)
print(result27)

result28 <- analyze_block_28(d)
print(result28)

result29 <- analyze_block_29(d)
print(result29)

result30 <- analyze_block_30(d)
print(result30)

result31 <- analyze_block_31(d)
print(result31)

result32 <- analyze_block_32(d)
print(result32)

result33 <- analyze_block_33(d)
print(result33)

result34 <- analyze_block_34(d)
print(result34)

result35 <- analyze_block_35(d)
print(result35)

result36 <- analyze_block_36(d)
print(result36)

result37 <- analyze_block_37(d)
print(result37)

result38 <- analyze_block_38(d)
print(result38)

result39 <- analyze_block_39(d)
print(result39)

result40 <- analyze_block_40(d)
print(result40)

result41 <- analyze_block_41(d)
print(result41)

result42 <- analyze_block_42(d)
print(result42)

result43 <- analyze_block_43(d)
print(result43)

result44 <- analyze_block_44(d)
print(result44)

result45 <- analyze_block_45(d)
print(result45)

result46 <- analyze_block_46(d)
print(result46)

result47 <- analyze_block_47(d)
print(result47)

result48 <- analyze_block_48(d)
print(result48)

result49 <- analyze_block_49(d)
print(result49)

result50 <- analyze_block_50(d)
print(result50)
