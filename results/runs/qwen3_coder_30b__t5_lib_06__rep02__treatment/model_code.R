# ---- functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 3]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 4]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 5]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 8]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 9]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 11]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 12]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 16]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 17]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 18]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 19]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 20]
  list(count = cnt)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 22]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 23]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 24]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 25]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 27]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 28]
  list(group_means = gm)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 29]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 32]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 34]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 35]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
  list(mean = mu)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 40]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 42]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 45]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 47]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 50]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

# ---- driver ----
source("functions.R")  # or paste all functions here

set.seed(123)
d <- data.frame(x1 = rnorm(100), x2 = rnorm(100), y = rnorm(100), g = sample(letters[1:3], 100, replace = TRUE))

results <- list()
results[["block1"]] <- analyze_block_1(d)
results[["block2"]] <- analyze_block_2(d)
results[["block3"]] <- analyze_block_3(d)
results[["block4"]] <- analyze_block_4(d)
results[["block5"]] <- analyze_block_5(d)
results[["block6"]] <- analyze_block_6(d)
results[["block7"]] <- analyze_block_7(d)
results[["block8"]] <- analyze_block_8(d)
results[["block9"]] <- analyze_block_9(d)
results[["block10"]] <- analyze_block_10(d)
results[["block11"]] <- analyze_block_11(d)
results[["block12"]] <- analyze_block_12(d)
results[["block13"]] <- analyze_block_13(d)
results[["block14"]] <- analyze_block_14(d)
results[["block15"]] <- analyze_block_15(d)
results[["block16"]] <- analyze_block_16(d)
results[["block17"]] <- analyze_block_17(d)
results[["block18"]] <- analyze_block_18(d)
results[["block19"]] <- analyze_block_19(d)
results[["block20"]] <- analyze_block_20(d)
results[["block21"]] <- analyze_block_21(d)
results[["block22"]] <- analyze_block_22(d)
results[["block23"]] <- analyze_block_23(d)
results[["block24"]] <- analyze_block_24(d)
results[["block25"]] <- analyze_block_25(d)
results[["block26"]] <- analyze_block_26(d)
results[["block27"]] <- analyze_block_27(d)
results[["block28"]] <- analyze_block_28(d)
results[["block29"]] <- analyze_block_29(d)
results[["block30"]] <- analyze_block_30(d)
results[["block31"]] <- analyze_block_31(d)
results[["block32"]] <- analyze_block_32(d)
results[["block33"]] <- analyze_block_33(d)
results[["block34"]] <- analyze_block_34(d)
results[["block35"]] <- analyze_block_35(d)
results[["block36"]] <- analyze_block_36(d)
results[["block37"]] <- analyze_block_37(d)
results[["block38"]] <- analyze_block_38(d)
results[["block39"]] <- analyze_block_39(d)
results[["block40"]] <- analyze_block_40(d)
results[["block41"]] <- analyze_block_41(d)
results[["block42"]] <- analyze_block_42(d)
results[["block43"]] <- analyze_block_43(d)
results[["block44"]] <- analyze_block_44(d)
results[["block45"]] <- analyze_block_45(d)
results[["block46"]] <- analyze_block_46(d)
results[["block47"]] <- analyze_block_47(d)
results[["block48"]] <- analyze_block_48(d)
results[["block49"]] <- analyze_block_49(d)
results[["block50"]] <- analyze_block_50(d)

# Print results
print(results)
