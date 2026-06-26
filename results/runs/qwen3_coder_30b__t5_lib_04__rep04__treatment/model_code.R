# ---- helper ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, y = y)
}

# ---- analysis ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_4 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_7 <- function(d) {
  list(cov_x1_x2 = cov(d$x1, d$x2))
}
analyze_block_8 <- function(d) {
  list(cov_x1_y = cov(d$x1, d$y))
}
analyze_block_9 <- function(d) {
  list(cov_x2_y = cov(d$x2, d$y))
}
analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 10]
  list(sd_z = sd(z))
}
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
  list(sd_z = sd(z))
}
analyze_block_12 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 12]
  list(sd_z = sd(z))
}
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
  list(r2 = summary(m)$r.squared)
}
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  list(r2 = summary(m)$r.squared)
}
analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
  list(r2 = summary(m)$r.squared)
}
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 16]
  list(r2 = summary(m)$r.squared)
}
analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 17]
  list(r2 = summary(m)$r.squared)
}
analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 18]
  list(r2 = summary(m)$r.squared)
}
analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 19]
  list(r2 = summary(m)$r.squared)
}
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  list(r2 = summary(m)$r.squared)
}
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  list(r2 = summary(m)$r.squared)
}
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 22]
  list(count_x1_gt_1 = cnt)
}
analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 23]
  list(r2 = summary(m)$r.squared)
}
analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 24]
  list(r2 = summary(m)$r.squared)
}
analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 25]
  list(r2 = summary(m)$r.squared)
}
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  list(r2 = summary(m)$r.squared)
}
analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 27]
  list(r2 = summary(m)$r.squared)
}
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 28]
  list(r2 = summary(m)$r.squared)
}
analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 29]
  list(r2 = summary(m)$r.squared)
}
analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  list(r2 = summary(m)$r.squared)
}
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  list(r2 = summary(m)$r.squared)
}
analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 32]
  list(r2 = summary(m)$r.squared)
}
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  list(r2 = summary(m)$r.squared)
}
analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 34]
  list(r2 = summary(m)$r.squared)
}
analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 35]
  list(r2 = summary(m)$r.squared)
}
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  list(r2 = summary(m)$r.squared)
}
analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 37]
  list(r2 = summary(m)$r.squared)
}
analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  list(r2 = summary(m)$r.squared)
}
analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  list(r2 = summary(m)$r.squared)
}
analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 40]
  list(r2 = summary(m)$r.squared)
}
analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  list(r2 = summary(m)$r.squared)
}
analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 42]
  list(r2 = summary(m)$r.squared)
}
analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  list(r2 = summary(m)$r.squared)
}
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
  list(r2 = summary(m)$r.squared)
}
analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 45]
  list(r2 = summary(m)$r.squared)
}
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  list(r2 = summary(m)$r.squared)
}
analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 47]
  list(r2 = summary(m)$r.squared)
}
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  list(r2 = summary(m)$r.squared)
}
analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  list(r2 = summary(m)$r.squared)
}
analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 50]
  list(r2 = summary(m)$r.squared)
}

# ---- driver ----
d <- make_data()

# ---- run analysis ----
results <- list(
  block_1 = analyze_block_1(d),
  block_2 = analyze_block_2(d),
  block_3 = analyze_block_3(d),
  block_4 = analyze_block_4(d),
  block_5 = analyze_block_5(d),
  block_6 = analyze_block_6(d),
  block_7 = analyze_block_7(d),
  block_8 = analyze_block_8(d),
  block_9 = analyze_block_9(d),
  block_10 = analyze_block_10(d),
  block_11 = analyze_block_11(d),
  block_12 = analyze_block_12(d),
  block_13 = analyze_block_13(d),
  block_14 = analyze_block_14(d),
  block_15 = analyze_block_15(d),
  block_16 = analyze_block_16(d),
  block_17 = analyze_block_17(d),
  block_18 = analyze_block_18(d),
  block_19 = analyze_block_19(d),
  block_20 = analyze_block_20(d),
  block_21 = analyze_block_21(d),
  block_22 = analyze_block_22(d),
  block_23 = analyze_block_23(d),
  block_24 = analyze_block_24(d),
  block_25 = analyze_block_25(d),
  block_26 = analyze_block_26(d),
  block_27 = analyze_block_27(d),
  block_28 = analyze_block_28(d),
  block_29 = analyze_block_29(d),
  block_30 = analyze_block_30(d),
  block_31 = analyze_block_31(d),
  block_32 = analyze_block_32(d),
  block_33 = analyze_block_33(d),
  block_34 = analyze_block_34(d),
  block_35 = analyze_block_35(d),
  block_36 = analyze_block_36(d),
  block_37 = analyze_block_37(d),
  block_38 = analyze_block_38(d),
  block_39 = analyze_block_39(d),
  block_40 = analyze_block_40(d),
  block_41 = analyze_block_41(d),
  block_42 = analyze_block_42(d),
  block_43 = analyze_block_43(d),
  block_44 = analyze_block_44(d),
  block_45 = analyze_block_45(d),
  block_46 = analyze_block_46(d),
  block_47 = analyze_block_47(d),
  block_48 = analyze_block_48(d),
  block_49 = analyze_block_49(d),
  block_50 = analyze_block_50(d)
)

# Print results
print(results)
