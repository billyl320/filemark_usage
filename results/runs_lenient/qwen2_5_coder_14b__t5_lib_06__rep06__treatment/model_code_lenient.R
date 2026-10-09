     m <- lm(y ~ x1, data = d)            # [block 1]
     m <- lm(y ~ x1 + x2, data = d)       # [block 1]
     cnt <- sum(d$x1 > 0)                 # [block 20]
     cnt <- sum(d$x1 > 1)                 # [block 20]
     gm <- tapply(d$y, d$g, median)       # [block 28]
     gm <- tapply(d$y, d$g, mean)         # [block 28]
     mu <- mean(d$x3)                     # [block 37]
     mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
# ---- make_data ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  summary(m)
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
  cor(d$x1, d$x2)                      # [block 2]
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
  var(d$y)                             # [block 3]
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
  sd(d$y)                              # [block 4]
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
  range(d$y)                           # [block 5]
}

# ---- analyze_block_6 ----
analyze_block_6 <- function(d) {
  quantile(d$y, c(0.25, 0.75))         # [block 6]
}

# ---- analyze_block_7 ----
analyze_block_7 <- function(d) {
  mean(d$x1)                           # [block 7]
}

# ---- analyze_block_8 ----
analyze_block_8 <- function(d) {
  sd(d$x1)                              # [block 8]
}

# ---- analyze_block_9 ----
analyze_block_9 <- function(d) {
  range(d$x1)                          # [block 9]
}

# ---- analyze_block_10 ----
analyze_block_10 <- function(d) {
  quantile(d$x1, c(0.25, 0.75))        # [block 10]
}

# ---- analyze_block_11 ----
analyze_block_11 <- function(d) {
  mean(d$x2)                           # [block 11]
}

# ---- analyze_block_12 ----
analyze_block_12 <- function(d) {
  sd(d$x2)                              # [block 12]
}

# ---- analyze_block_13 ----
analyze_block_13 <- function(d) {
  range(d$x2)                          # [block 13]
}

# ---- analyze_block_14 ----
analyze_block_14 <- function(d) {
  quantile(d$x2, c(0.25, 0.75))        # [block 14]
}

# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
  mean(d$g == "a")                      # [block 15]
}

# ---- analyze_block_16 ----
analyze_block_16 <- function(d) {
  mean(d$g == "b")                      # [block 16]
}

# ---- analyze_block_17 ----
analyze_block_17 <- function(d) {
  mean(d$x3, na.rm = TRUE)             # [block 17]
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
  sd(d$x3, na.rm = TRUE)                # [block 18]
}

# ---- analyze_block_19 ----
analyze_block_19 <- function(d) {
  range(d$x3, na.rm = TRUE)             # [block 19]
}

# ---- analyze_block_20 ----
analyze_block_20 <- function(d) {
  sum(d$x1 > 1)                         # [block 20]
}

# ---- analyze_block_21 ----
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  summary(m)
}

# ---- analyze_block_22 ----
analyze_block_22 <- function(d) {
  mean(d$x3, na.rm = TRUE)             # [block 22]
}

# ---- analyze_block_23 ----
analyze_block_23 <- function(d) {
  sd(d$x3, na.rm = TRUE)                # [block 23]
}

# ---- analyze_block_24 ----
analyze_block_24 <- function(d) {
  range(d$x3, na.rm = TRUE)             # [block 24]
}

# ---- analyze_block_25 ----
analyze_block_25 <- function(d) {
  sum(d$x1 > 1)                         # [block 25]
}

# ---- analyze_block_26 ----
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  summary(m)
}

# ---- analyze_block_27 ----
analyze_block_27 <- function(d) {
  mean(d$x3, na.rm = TRUE)             # [block 27]
}

# ---- analyze_block_28 ----
analyze_block_28 <- function(d) {
  tapply(d$y, d$g, mean)                # [block 28]
}

# ---- analyze_block_29 ----
analyze_block_29 <- function(d) {
  sd(d$x1)                              # [block 29]
}

# ---- analyze_block_30 ----
analyze_block_30 <- function(d) {
  sum(d$x1 > 1)                         # [block 30]
}

# ---- analyze_block_31 ----
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  summary(m)
}

# ---- analyze_block_32 ----
analyze_block_32 <- function(d) {
  mean(d$x3, na.rm = TRUE)             # [block 32]
}

# ---- analyze_block_33 ----
analyze_block_33 <- function(d) {
  sd(d$x3, na.rm = TRUE)                # [block 33]
}

# ---- analyze_block_34 ----
analyze_block_34 <- function(d) {
  range(d$x3, na.rm = TRUE)             # [block 34]
}

# ---- analyze_block_35 ----
analyze_block_35 <- function(d) {
  sum(d$x1 > 1)                         # [block 35]
}

# ---- analyze_block_36 ----
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  summary(m)
}

# ---- analyze_block_37 ----
analyze_block_37 <- function(d) {
  mean(d$x3, na.rm = TRUE)             # [block 37]
}

# ---- analyze_block_38 ----
analyze_block_38 <- function(d) {
  tapply(d$y, d$g, mean)                # [block 38]
}

# ---- analyze_block_39 ----
analyze_block_39 <- function(d) {
  sd(d$x1)                              # [block 39]
}

# ---- analyze_block_40 ----
analyze_block_40 <- function(d) {
  sum(d$x1 > 1)                         # [block 40]
}

# ---- analyze_block_41 ----
analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  summary(m)
}

# ---- analyze_block_42 ----
analyze_block_42 <- function(d) {
  mean(d$x3, na.rm = TRUE)             # [block 42]
}

# ---- analyze_block_43 ----
analyze_block_43 <- function(d) {
  sd(d$x3, na.rm = TRUE)                # [block 43]
}

# ---- analyze_block_44 ----
analyze_block_44 <- function(d) {
  range(d$x3, na.rm = TRUE)             # [block 44]
}

# ---- analyze_block_45 ----
analyze_block_45 <- function(d) {
  sum(d$x1 > 1)                         # [block 45]
}

# ---- analyze_block_46 ----
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  summary(m)
}

# ---- analyze_block_47 ----
analyze_block_47 <- function(d) {
  mean(d$x3, na.rm = TRUE)             # [block 47]
}

# ---- analyze_block_48 ----
analyze_block_48 <- function(d) {
  tapply(d$y, d$g, mean)                # [block 48]
}

# ---- analyze_block_49 ----
analyze_block_49 <- function(d) {
  sd(d$x1)                              # [block 49]
}

# ---- analyze_block_50 ----
analyze_block_50 <- function(d) {
  sum(d$x1 > 1)                         # [block 50]
}

# ---- analyze_block_51 ----
analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 51]
  summary(m)
}

# ---- analyze_block_52 ----
analyze_block_52 <- function(d) {
  mean(d$x3, na.rm = TRUE)             # [block 52]
}

# ---- analyze_block_53 ----
analyze_block_53 <- function(d) {
  sd(d$x3, na.rm = TRUE)                # [block 53]
}

# ---- analyze_block_54 ----
analyze_block_54 <- function(d) {
  range(d$x3, na.rm = TRUE)             # [block 54]
}

# ---- analyze_block_55 ----
analyze_block_55 <- function(d) {
  sum(d$x1 > 1)                         # [block 55]
}

# ---- driver code ----
set.seed(123)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
print(res_21)
print(res_22)
print(res_23)
print(res_24)
print(res_25)
print(res_26)
print(res_27)
print(res_28)
print(res_29)
print(res_30)
print(res_31)
print(res_32)
print(res_33)
print(res_34)
print(res_35)
print(res_36)
print(res_37)
print(res_38)
print(res_39)
print(res_40)
print(res_41)
print(res_42)
print(res_43)
print(res_44)
print(res_45)
print(res_46)
print(res_47)
print(res_48)
print(res_49)
print(res_50)
print(res_51)
print(res_52)
print(res_53)
print(res_54)
print(res_55)
