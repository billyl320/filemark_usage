# ---- helper ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 10)] <- NA
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis ----
analyze_block_1 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 1]
}

analyze_block_2 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 2]
}

analyze_block_3 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 3]
}

analyze_block_4 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 4]
}

analyze_block_5 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 5]
}

analyze_block_6 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 6]
}

analyze_block_7 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 7]
}

analyze_block_8 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 8]
}

analyze_block_9 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 9]
}

analyze_block_10 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 10]
}

analyze_block_11 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 11]
}

analyze_block_12 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 12]
}

analyze_block_13 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 13]
}

analyze_block_14 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 14]
}

analyze_block_15 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 15]
}

analyze_block_16 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 16]
}

analyze_block_17 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 17]
}

analyze_block_18 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 18]
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 19]
}

analyze_block_20 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 20]
}

analyze_block_21 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 21]
}

analyze_block_22 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 22]
}

analyze_block_23 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 23]
}

analyze_block_24 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 24]
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 25]
  z
}

analyze_block_26 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 26]
}

analyze_block_27 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 27]
}

analyze_block_28 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 28]
}

analyze_block_29 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 29]
}

analyze_block_30 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 30]
}

analyze_block_31 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 31]
}

analyze_block_32 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 32]
}

analyze_block_33 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 33]
}

analyze_block_34 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 34]
}

analyze_block_35 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 35]
}

analyze_block_36 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 36]
}

analyze_block_37 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 37]
}

analyze_block_38 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 38]
}

analyze_block_39 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 39]
}

analyze_block_40 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 40]
}

analyze_block_41 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 41]
}

analyze_block_42 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 42]
}

analyze_block_43 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 43]
}

analyze_block_44 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 44]
}

analyze_block_45 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 45]
}

analyze_block_46 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 46]
}

analyze_block_47 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 47]
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_49 <- function(d) {
  gm <- tapply(d$y, d$g, mean)          # [block 49]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 50]
  z
}

analyze_block_51 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 51]
}

analyze_block_52 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 52]
}

analyze_block_53 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 53]
}

analyze_block_54 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 54]
}

analyze_block_55 <- function(d) {
  lm(y ~ x1 + x2, data = d)            # [block 55]
}

# ---- driver ----
set.seed(42)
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
