# ---- functions ----

make_data <- function() {
  n <- 500
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(x1, x2, y, g)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 1]
  list(z = z)
}

analyze_block_2 <- function(d) {
  # Calculate the correlation between x1 and x2
  cor_xy <- cor(d$x1, d$x2)  # [block 2]
  list(cor_xy = cor_xy)
}

analyze_block_3 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 3]
  summary(m)
}

analyze_block_4 <- function(d) {
  # Calculate the mean of y for each group in g
  means_y_by_g <- tapply(d$y, d$g, mean)  # [block 4]
  list(means_y_by_g = means_y_by_g)
}

analyze_block_5 <- function(d) {
  # Calculate the median of x1
  med_x1 <- median(d$x1)  # [block 5]
  list(med_x1 = med_x1)
}

analyze_block_6 <- function(d) {
  # Fit a linear model with y as response and x1 as predictor
  m <- lm(y ~ x1, data = d)  # [block 6]
  summary(m)
}

analyze_block_7 <- function(d) {
  # Calculate the variance of x2
  var_x2 <- var(d$x2)  # [block 7]
  list(var_x2 = var_x2)
}

analyze_block_8 <- function(d) {
  # Fit a linear model with y as response and x2 as predictor
  m <- lm(y ~ x2, data = d)  # [block 8]
  summary(m)
}

analyze_block_9 <- function(d) {
  # Calculate the standard deviation of y
  sd_y <- sd(d$y)  # [block 9]
  list(sd_y = sd_y)
}

analyze_block_10 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 10]
  summary(m)
}

analyze_block_11 <- function(d) {
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
  list(z = z)
}

analyze_block_12 <- function(d) {
  # Calculate the correlation between y and x1
  cor_yx1 <- cor(d$y, d$x1)  # [block 12]
  list(cor_yx1 = cor_yx1)
}

analyze_block_13 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 13]
  summary(m)
}

analyze_block_14 <- function(d) {
  # Calculate the mean of x1 for each group in g
  means_x1_by_g <- tapply(d$x1, d$g, mean)  # [block 14]
  list(means_x1_by_g = means_x1_by_g)
}

analyze_block_15 <- function(d) {
  # Calculate the median of x2
  med_x2 <- median(d$x2)  # [block 15]
  list(med_x2 = med_x2)
}

analyze_block_16 <- function(d) {
  # Fit a linear model with y as response and x2 as predictor
  m <- lm(y ~ x2, data = d)  # [block 16]
  summary(m)
}

analyze_block_17 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt <- sum(d$x1 > 1)  # [block 17]
  list(cnt = cnt)
}

analyze_block_18 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 18]
  summary(m)
}

analyze_block_19 <- function(d) {
  # Calculate the mean of x2 for each group in g
  means_x2_by_g <- tapply(d$x2, d$g, mean)  # [block 19]
  list(means_x2_by_g = means_x2_by_g)
}

analyze_block_20 <- function(d) {
  # Calculate the standard deviation of x1
  sd_x1 <- sd(d$x1)  # [block 20]
  list(sd_x1 = sd_x1)
}

analyze_block_21 <- function(d) {
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 21]
  list(z = z)
}

analyze_block_22 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt <- sum(d$x1 > 1)  # [block 22]
  list(cnt = cnt)
}

analyze_block_23 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 23]
  summary(m)
}

analyze_block_24 <- function(d) {
  # Calculate the mean of y for each group in g
  means_y_by_g <- tapply(d$y, d$g, mean)  # [block 24]
  list(means_y_by_g = means_y_by_g)
}

analyze_block_25 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 25]
  summary(m)
}

analyze_block_26 <- function(d) {
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 26]
  list(z = z)
}

analyze_block_27 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt <- sum(d$x1 > 1)  # [block 27]
  list(cnt = cnt)
}

analyze_block_28 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 28]
  summary(m)
}

analyze_block_29 <- function(d) {
  # Calculate the mean of x2 for each group in g
  means_x2_by_g <- tapply(d$x2, d$g, mean)  # [block 29]
  list(means_x2_by_g = means_x2_by_g)
}

analyze_block_30 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 30]
  summary(m)
}

analyze_block_31 <- function(d) {
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 31]
  list(z = z)
}

analyze_block_32 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt <- sum(d$x1 > 1)  # [block 32]
  list(cnt = cnt)
}

analyze_block_33 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 33]
  summary(m)
}

analyze_block_34 <- function(d) {
  # Calculate the mean of x1 for each group in g
  means_x1_by_g <- tapply(d$x1, d$g, mean)  # [block 34]
  list(means_x1_by_g = means_x1_by_g)
}

analyze_block_35 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 35]
  summary(m)
}

analyze_block_36 <- function(d) {
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 36]
  list(z = z)
}

analyze_block_37 <- function(d) {
  # Count the number of observations where x1 > 1
  cnt <- sum(d$x1 > 1)  # [block 37]
  list(cnt = cnt)
}

analyze_block_38 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 38]
  summary(m)
}

analyze_block_39 <- function(d) {
  # Calculate the mean of x2 for each group in g
  means_x2_by_g <- tapply(d$x2, d$g, mean)  # [block 39]
  list(means_x2_by_g = means_x2_by_g)
}

analyze_block_40 <- function(d) {
  # Fit a linear model with y as response and x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)  # [block 40]
  summary(m)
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
