# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 3 + 2 * x1 + 4 * x2 + rnorm(n, sd = 2)
  g <- sample(letters[1:3], n, replace = TRUE)
  x3 <- rnorm(n)
  x3[sample(1:n, 10)] <- NA
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # [block 1]
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_2 <- function(d) {
  # [block 2]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z, mean_z = mean(z), sd_z = sd(z))
}

analyze_block_3 <- function(d) {
  # [block 3]
  summary(d$x1)
}

analyze_block_4 <- function(d) {
  # [block 4]
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  # [block 5]
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_6 <- function(d) {
  # [block 6]
  summary(d$g)
}

analyze_block_7 <- function(d) {
  # [block 7]
  table(d$g)
}

analyze_block_8 <- function(d) {
  # [block 8]
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

analyze_block_9 <- function(d) {
  # [block 9]
  sd_y_by_g <- tapply(d$y, d$g, sd)
  list(sd_y_by_g = sd_y_by_g)
}

analyze_block_10 <- function(d) {
  # [block 10]
  var_y_by_g <- tapply(d$y, d$g, var)
  list(var_y_by_g = var_y_by_g)
}

analyze_block_11 <- function(d) {
  # [block 11]
  cor_x1_y_by_g <- tapply(1:nrow(d), d$g, function(i) cor(d$x1[i], d$y[i]))
  list(cor_x1_y_by_g = cor_x1_y_by_g)
}

analyze_block_12 <- function(d) {
  # [block 12]
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_13 <- function(d) {
  # [block 13]
  coef(lm(y ~ x1 + x2, data = d))
}

analyze_block_14 <- function(d) {
  # [block 14]
  summary(lm(y ~ x1, data = d))
}

analyze_block_15 <- function(d) {
  # [block 15]
  coef(lm(y ~ x1, data = d))
}

analyze_block_16 <- function(d) {
  # [block 16]
  summary(lm(y ~ g + x1 + x2, data = d))
}

analyze_block_17 <- function(d) {
  # [block 17]
  coef(lm(y ~ g + x1 + x2, data = d))
}

analyze_block_18 <- function(d) {
  # [block 18]
  summary(lm(y ~ g, data = d))
}

analyze_block_19 <- function(d) {
  # [block 19]
  coef(lm(y ~ g, data = d))
}

analyze_block_20 <- function(d) {
  # [block 20]
  summary(lm(y ~ x3 + x1 + x2, data = d))
}

analyze_block_21 <- function(d) {
  # [block 21]
  coef(lm(y ~ x3 + x1 + x2, data = d))
}

analyze_block_22 <- function(d) {
  # [block 22]
  summary(lm(y ~ x3, data = d))
}

analyze_block_23 <- function(d) {
  # [block 23]
  coef(lm(y ~ x3, data = d))
}

analyze_block_24 <- function(d) {
  # [block 24]
  summary(lm(y ~ g + x3 + x1 + x2, data = d))
}

analyze_block_25 <- function(d) {
  # [block 25]
  coef(lm(y ~ g + x3 + x1 + x2, data = d))
}

analyze_block_26 <- function(d) {
  # [block 26]
  summary(lm(y ~ g + x3, data = d))
}

analyze_block_27 <- function(d) {
  # [block 27]
  coef(lm(y ~ g + x3, data = d))
}

analyze_block_28 <- function(d) {
  # [block 28]
  summary(lm(y ~ g + x1, data = d))
}

analyze_block_29 <- function(d) {
  # [block 29]
  coef(lm(y ~ g + x1, data = d))
}

analyze_block_30 <- function(d) {
  # [block 30]
  summary(lm(y ~ g + x2, data = d))
}

analyze_block_31 <- function(d) {
  # [block 31]
  coef(lm(y ~ g + x2, data = d))
}

analyze_block_32 <- function(d) {
  # [block 32]
  summary(lm(y ~ x3 + x1, data = d))
}

analyze_block_33 <- function(d) {
  # [block 33]
  coef(lm(y ~ x3 + x1, data = d))
}

analyze_block_34 <- function(d) {
  # [block 34]
  summary(lm(y ~ x3 + x2, data = d))
}

analyze_block_35 <- function(d) {
  # [block 35]
  coef(lm(y ~ x3 + x2, data = d))
}

analyze_block_36 <- function(d) {
  # [block 36]
  summary(lm(y ~ g + x3 + x1, data = d))
}

analyze_block_37 <- function(d) {
  # [block 37]
  coef(lm(y ~ g + x3 + x1, data = d))
}

analyze_block_38 <- function(d) {
  # [block 38]
  summary(lm(y ~ g + x3 + x2, data = d))
}

analyze_block_39 <- function(d) {
  # [block 39]
  coef(lm(y ~ g + x3 + x2, data = d))
}

analyze_block_40 <- function(d) {
  # [block 40]
  summary(lm(y ~ g + x1 + x2, data = d))
}

analyze_block_41 <- function(d) {
  # [block 41]
  coef(lm(y ~ g + x1 + x2, data = d))
}

analyze_block_42 <- function(d) {
  # [block 42]
  summary(lm(y ~ x3 + x1 + x2, data = d))
}

analyze_block_43 <- function(d) {
  # [block 43]
  coef(lm(y ~ x3 + x1 + x2, data = d))
}

analyze_block_44 <- function(d) {
  # [block 44]
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_45 <- function(d) {
  # [block 45]
  coef(lm(y ~ x1 + x2, data = d))
}

analyze_block_46 <- function(d) {
  # [block 46]
  summary(lm(y ~ g + x3 + x1 + x2, data = d))
}

analyze_block_47 <- function(d) {
  # [block 47]
  coef(lm(y ~ g + x3 + x1 + x2, data = d))
}

analyze_block_48 <- function(d) {
  # [block 48]
  summary(lm(y ~ g + x3 + x1, data = d))
}

analyze_block_49 <- function(d) {
  # [block 49]
  coef(lm(y ~ g + x3 + x1, data = d))
}

analyze_block_50 <- function(d) {
  # [block 50]
  summary(lm(y ~ g + x3 + x2, data = d))
}

analyze_block_51 <- function(d) {
  # [block 51]
  coef(lm(y ~ g + x3 + x2, data = d))
}

analyze_block_52 <- function(d) {
  # [block 52]
  summary(lm(y ~ g + x1 + x2, data = d))
}

analyze_block_53 <- function(d) {
  # [block 53]
  coef(lm(y ~ g + x1 + x2, data = d))
}

analyze_block_54 <- function(d) {
  # [block 54]
  summary(lm(y ~ x3 + x1 + x2, data = d))
}

analyze_block_55 <- function(d) {
  # [block 55]
  coef(lm(y ~ x3 + x1 + x2, data = d))
}

analyze_block_56 <- function(d) {
  # [block 56]
  summary(lm(y ~ g + x3 + x1 + x2, data = d))
}

analyze_block_57 <- function(d) {
  # [block 57]
  coef(lm(y ~ g + x3 + x1 + x2, data = d))
}

analyze_block_58 <- function(d) {
  # [block 58]
  summary(lm(y ~ g + x3 + x1, data = d))
}

analyze_block_59 <- function(d) {
  # [block 59]
  coef(lm(y ~ g + x3 + x1, data = d))
}

analyze_block_60 <- function(d) {
  # [block 60]
  summary(lm(y ~ g + x3 + x2, data = d))
}

analyze_block_61 <- function(d) {
  # [block 61]
  coef(lm(y ~ g + x3 + x2, data = d))
}

analyze_block_62 <- function(d) {
  # [block 62]
  summary(lm(y ~ g + x1 + x2, data = d))
}

analyze_block_63 <- function(d) {
  # [block 63]
  coef(lm(y ~ g + x1 + x2, data = d))
}

# ---- driver code ----
set.seed(42)
d <- make_data()

res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d),
  analyze_block_49(d),
  analyze_block_50(d),
  analyze_block_51(d),
  analyze_block_52(d),
  analyze_block_53(d),
  analyze_block_54(d),
  analyze_block_55(d),
  analyze_block_56(d),
  analyze_block_57(d),
  analyze_block_58(d),
  analyze_block_59(d),
  analyze_block_60(d),
  analyze_block_61(d),
  analyze_block_62(d),
  analyze_block_63(d)
)

# Print results
for (i in seq_along(res_list)) {
  cat("Block", i, ":\n")
  print(res_list[[i]])
  cat("\n\n")
}
