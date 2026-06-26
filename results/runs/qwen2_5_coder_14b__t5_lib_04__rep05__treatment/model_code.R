# ---- generate data ----

make_data <- function() {
  n <- sample(50:100, size = 1)
  g <- sample(c("a", "b"), size = n, replace = TRUE)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 1]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_2 <- function(d) {
  # calculate the correlation between x1 and x2
  cor_x1_x2 <- cor(d$x1, d$x2) # [block 2]
  list(correlation = cor_x1_x2)
}

analyze_block_3 <- function(d) {
  # linear model with both predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 3]
  summary(m)
}

analyze_block_4 <- function(d) {
  # predict y from the model
  pred_y <- predict(analyze_block_3(d)) # [block 4]
  list(predictions = pred_y)
}

analyze_block_5 <- function(d) {
  # residual analysis
  resids <- residuals(analyze_block_3(d)) # [block 5]
  list(residuals = resids)
}

analyze_block_6 <- function(d) {
  # ANOVA table for the model
  anova_table <- anova(analyze_block_3(d)) # [block 6]
  anova_table
}

analyze_block_7 <- function(d) {
  # plot of x1 vs y
  plot(d$x1, d$y, main = "x1 vs y", xlab = "x1", ylab = "y") # [block 7]
}

analyze_block_8 <- function(d) {
  # plot of x2 vs y
  plot(d$x2, d$y, main = "x2 vs y", xlab = "x2", ylab = "y") # [block 8]
}

analyze_block_9 <- function(d) {
  # boxplot of y by group
  boxplot(y ~ g, data = d, main = "Boxplot of y by Group", xlab = "Group", ylab = "y") # [block 9]
}

analyze_block_10 <- function(d) {
  # summary statistics for y
  summary_y <- summary(d$y) # [block 10]
  list(min = summary_y[["Min."]], max = summary_y[["Max."]], mean = summary_y[["Mean"]], sd = summary_y[["Std. Dev."]])
}

analyze_block_11 <- function(d) {
  # standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_12 <- function(d) {
  # calculate the correlation between x1 and x2
  cor_x1_x2 <- cor(d$x1, d$x2) # [block 12]
  list(correlation = cor_x1_x2)
}

analyze_block_13 <- function(d) {
  # linear model with both predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 13]
  summary(m)
}

analyze_block_14 <- function(d) {
  # predict y from the model
  pred_y <- predict(analyze_block_13(d)) # [block 14]
  list(predictions = pred_y)
}

analyze_block_15 <- function(d) {
  # residual analysis
  resids <- residuals(analyze_block_13(d)) # [block 15]
  list(residuals = resids)
}

analyze_block_16 <- function(d) {
  # ANOVA table for the model
  anova_table <- anova(analyze_block_13(d)) # [block 16]
  anova_table
}

analyze_block_17 <- function(d) {
  # plot of x1 vs y
  plot(d$x1, d$y, main = "x1 vs y", xlab = "x1", ylab = "y") # [block 17]
}

analyze_block_18 <- function(d) {
  # plot of x2 vs y
  plot(d$x2, d$y, main = "x2 vs y", xlab = "x2", ylab = "y") # [block 18]
}

analyze_block_19 <- function(d) {
  # boxplot of y by group
  boxplot(y ~ g, data = d, main = "Boxplot of y by Group", xlab = "Group", ylab = "y") # [block 19]
}

analyze_block_20 <- function(d) {
  # summary statistics for y
  summary_y <- summary(d$y) # [block 20]
  list(min = summary_y[["Min."]], max = summary_y[["Max."]], mean = summary_y[["Mean"]], sd = summary_y[["Std. Dev."]])
}

analyze_block_21 <- function(d) {
  # standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 21]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_22 <- function(d) {
  # count observations where x1 > 1
  cnt <- sum(d$x1 > 1) # [block 22]
  list(count_x1_gt_1 = cnt)
}

analyze_block_23 <- function(d) {
  # linear model with both predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 23]
  summary(m)
}

analyze_block_24 <- function(d) {
  # predict y from the model
  pred_y <- predict(analyze_block_23(d)) # [block 24]
  list(predictions = pred_y)
}

analyze_block_25 <- function(d) {
  # residual analysis
  resids <- residuals(analyze_block_23(d)) # [block 25]
  list(residuals = resids)
}

analyze_block_26 <- function(d) {
  # ANOVA table for the model
  anova_table <- anova(analyze_block_23(d)) # [block 26]
  anova_table
}

analyze_block_27 <- function(d) {
  # plot of x1 vs y
  plot(d$x1, d$y, main = "x1 vs y", xlab = "x1", ylab = "y") # [block 27]
}

analyze_block_28 <- function(d) {
  # plot of x2 vs y
  plot(d$x2, d$y, main = "x2 vs y", xlab = "x2", ylab = "y") # [block 28]
}

analyze_block_29 <- function(d) {
  # boxplot of y by group
  boxplot(y ~ g, data = d, main = "Boxplot of y by Group", xlab = "Group", ylab = "y") # [block 29]
}

analyze_block_30 <- function(d) {
  # summary statistics for y
  summary_y <- summary(d$y) # [block 30]
  list(min = summary_y[["Min."]], max = summary_y[["Max."]], mean = summary_y[["Mean"]], sd = summary_y[["Std. Dev."]])
}

analyze_block_31 <- function(d) {
  # standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 31]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_32 <- function(d) {
  # count observations where x1 > 1
  cnt <- sum(d$x1 > 1) # [block 32]
  list(count_x1_gt_1 = cnt)
}

analyze_block_33 <- function(d) {
  # linear model with both predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 33]
  summary(m)
}

analyze_block_34 <- function(d) {
  # residual analysis
  resids <- residuals(analyze_block_33(d)) # [block 34]
  list(residuals = resids)
}

analyze_block_35 <- function(d) {
  # ANOVA table for the model
  anova_table <- anova(analyze_block_33(d)) # [block 35]
  anova_table
}

analyze_block_36 <- function(d) {
  # plot of x1 vs y
  plot(d$x1, d$y, main = "x1 vs y", xlab = "x1", ylab = "y") # [block 36]
}

analyze_block_37 <- function(d) {
  # plot of x2 vs y
  plot(d$x2, d$y, main = "x2 vs y", xlab = "x2", ylab = "y") # [block 37]
}

analyze_block_38 <- function(d) {
  # boxplot of y by group
  boxplot(y ~ g, data = d, main = "Boxplot of y by Group", xlab = "Group", ylab = "y") # [block 38]
}

analyze_block_39 <- function(d) {
  # summary statistics for y
  summary_y <- summary(d$y) # [block 39]
  list(min = summary_y[["Min."]], max = summary_y[["Max."]], mean = summary_y[["Mean"]], sd = summary_y[["Std. Dev."]])
}

analyze_block_40 <- function(d) {
  # standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 40]
  list(mean_z = mean(z), sd_z = sd(z))
}

# ---- main script ----

set.seed(123) # for reproducibility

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
