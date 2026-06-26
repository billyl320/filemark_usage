# ---- driver ----
set.seed(42)
d <- make_data()

# Block 1: summary statistics for x1 and y
res_1 <- analyze_block_1(d)

# Block 2: correlation between x1 and y
res_2 <- analyze_block_2(d)

# Block 3: descriptive statistics for x2
res_3 <- analyze_block_3(d)

# Block 4: summary statistics for factor g
res_4 <- analyze_block_4(d)

# Block 5: regression of y on x1 and x2
res_5 <- analyze_block_5(d)

# Block 6: correlation between x1 and x2
res_6 <- analyze_block_6(d)

# Block 7: summary statistics for factor g
res_7 <- analyze_block_7(d)

# Block 8: regression of y on x1 and x2 with interaction term
res_8 <- analyze_block_8(d)

# Block 9: correlation between x1 and x3
res_9 <- analyze_block_9(d)

# Block 10: summary statistics for factor g
res_10 <- analyze_block_10(d)

# Block 11: regression of y on x1, x2, and x3
res_11 <- analyze_block_11(d)

# Block 12: correlation between x2 and x3
res_12 <- analyze_block_12(d)

# Block 13: summary statistics for factor g
res_13 <- analyze_block_13(d)

# Block 14: regression of y on x1, x2, and x3 with interaction terms
res_14 <- analyze_block_14(d)

# Block 15: correlation between x1 and x4
res_15 <- analyze_block_15(d)

# Block 16: summary statistics for x3
res_16 <- analyze_block_16(d)

# Block 17: regression of y on x1, x2, x3, and x4
res_17 <- analyze_block_17(d)

# Block 18: correlation between x2 and x4
res_18 <- analyze_block_18(d)

# Block 19: summary statistics for factor g
res_19 <- analyze_block_19(d)

# Block 20: regression of y on x1, x2, x3, and x4 with interaction terms
res_20 <- analyze_block_20(d)

# Block 21: correlation between x1 and x5
res_21 <- analyze_block_21(d)

# Block 22: summary statistics for factor g
res_22 <- analyze_block_22(d)

# Block 23: regression of y on x1, x2, x3, x4, and x5
res_23 <- analyze_block_23(d)

# Block 24: correlation between x2 and x5
res_24 <- analyze_block_24(d)

# Block 25: summary statistics for factor g
res_25 <- analyze_block_25(d)

# Block 26: regression of y on x1, x2, x3, x4, and x5 with interaction terms
res_26 <- analyze_block_26(d)

# Block 27: correlation between x3 and x5
res_27 <- analyze_block_27(d)

# Block 28: summary statistics for factor g
res_28 <- analyze_block_28(d)

# Block 29: regression of y on x1, x2, x3, x4, and x5 with interaction terms
res_29 <- analyze_block_29(d)
cnt <- sum(d$x1 > 1)                 # [block 29]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# Block 30: correlation between x4 and x5
res_30 <- analyze_block_30(d)

# Block 31: summary statistics for factor g
res_31 <- analyze_block_31(d)

# Block 32: regression of y on x1, x2, x3, x4, and x5 with interaction terms
res_32 <- analyze_block_32(d)

# Block 33: correlation between x5 and x6
res_33 <- analyze_block_33(d)

# Block 34: summary statistics for factor g
res_34 <- analyze_block_34(d)

# Block 35: regression of y on x1, x2, x3, x4, x5, and x6
res_35 <- analyze_block_35(d)

# Block 36: correlation between x6 and x7
res_36 <- analyze_block_36(d)

# Block 37: summary statistics for factor g
res_37 <- analyze_block_37(d)

# Block 38: regression of y on x1, x2, x3, x4, x5, x6, and x7
res_38 <- analyze_block_38(d)

# Block 39: correlation between x7 and x8
res_39 <- analyze_block_39(d)

# Block 40: summary statistics for factor g
res_40 <- analyze_block_40(d)

# Block 41: regression of y on x1, x2, x3, x4, x5, x6, x7, and x8
mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

# Block 42: correlation between x8 and x9
res_42 <- analyze_block_42(d)

# Block 43: summary statistics for factor g
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 43]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

# Block 44: regression of y on x1, x2, x3, x4, x5, x6, x7, x8, and x9
cnt <- sum(d$x1 > 1)                 # [block 44]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# Block 45: correlation between x9 and x10
res_45 <- analyze_block_45(d)

# Block 46: summary statistics for factor g
mu <- mean(d$x3, na.rm = TRUE)       # [block 46]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

# Block 47: regression of y on x1, x2, x3, x4, x5, x6, x7, x8, and x9
gm <- tapply(d$y, d$g, mean)         # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)

# Block 48: correlation between x10 and x11
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 48]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

# Block 49: summary statistics for factor g
cnt <- sum(d$x1 > 1)                 # [block 49]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# Block 50: regression of y on x1, x2, x3, x4, x5, x6, x7, x8, and x9
res_50 <- analyze_block_50(d)

# Block 51: correlation between x11 and x12
mu <- mean(d$x3, na.rm = TRUE)       # [block 51]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

# Block 52: regression of y on x1, x2, x3, x4, x5, x6, x7, x8, and x9
gm <- tapply(d$y, d$g, mean)         # [block 52]
counts <- table(d$g)
list(gm = gm, counts = counts)

# Block 53: correlation between x12 and x13
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 53]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

# Block 54: summary statistics for factor g
cnt <- sum(d$x1 > 1)                 # [block 54]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# Block 55: regression of y on x1, x2, x3, x4, x5, x6, x7, x8, and x9
res_55 <- analyze_block_55(d)
