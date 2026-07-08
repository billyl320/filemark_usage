# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

analyze_block_1 <- function(d) {
  sd(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$x1)
}

analyze_block_3 <- function(d) {
  sd(d$x2)
}

analyze_block_4 <- function(d) {
  mean(d$x2)
}

analyze_block_5 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_6 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_7 <- function(d) {
  table(d$g)
}

analyze_block_8 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_9 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_14 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_15 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_17 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_18 <- function(d) {
  sd(d$x1[d$g == "A"])
}

analyze_block_19 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_20 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_21 <- function(d) {
  mean(d$x1[d$g == "B"])
}

analyze_block_22 <- function(d) {
  cor(d$x1, d$y)[1]
}

analyze_block_23 <- function(d) {
  cor(d$x2, d$y)[1]
}

analyze_block_24 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")[1]
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 3]
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x2, data = d))$coefficients[2, 3]
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))$coefficients[2, 3]
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 3]
}

analyze_block_29 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))$coefficients[2, 3]
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))$coefficients[2, 3]
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))$coefficients[2, 3]
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x1, data = d))$r.squared
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x2, data = d))$r.squared
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))$r.squared
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$r.squared
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))$r.squared
}

analyze_block_37 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))$r.squared
}

analyze_block_38 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))$r.squared
}

analyze_block_39 <- function(d) {
  sd(d$x1)
}

analyze_block_40 <- function(d) {
  mean(d$x1)
}

analyze_block_41 <- function(d) {
  sd(d$x2)
}

analyze_block_42 <- function(d) {
  mean(d$x2)
}

analyze_block_43 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_44 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_45 <- function(d) {
  table(d$g)
}

analyze_block_46 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_47 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_48 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_49 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_50 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_51 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_52 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_56 <- function(d) {
  sd(d$x1[d$g == "A"])
}

analyze_block_57 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_58 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_59 <- function(d) {
  mean(d$x1[d$g == "B"])
}

analyze_block_60 <- function(d) {
  cor(d$x1, d$y)[1]
}

analyze_block_61 <- function(d) {
  cor(d$x2, d$y)[1]
}

analyze_block_62 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")[1]
}

analyze_block_63 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 3]
}

analyze_block_64 <- function(d) {
  summary(lm(y ~ x2, data = d))$coefficients[2, 3]
}

analyze_block_65 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))$coefficients[2, 3]
}

analyze_block_66 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 3]
}

analyze_block_67 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))$coefficients[2, 3]
}

analyze_block_68 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))$coefficients[2, 3]
}

analyze_block_69 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))$coefficients[2, 3]
}

analyze_block_70 <- function(d) {
  summary(lm(y ~ x1, data = d))$r.squared
}

analyze_block_71 <- function(d) {
  summary(lm(y ~ x2, data = d))$r.squared
}

analyze_block_72 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))$r.squared
}

analyze_block_73 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$r.squared
}

analyze_block_74 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))$r.squared
}

analyze_block_75 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))$r.squared
}

analyze_block_76 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))$r.squared
}

analyze_block_77 <- function(d) {
  sd(d$x1)
}

analyze_block_78 <- function(d) {
  mean(d$x1)
}

analyze_block_79 <- function(d) {
  sd(d$x2)
}

analyze_block_80 <- function(d) {
  mean(d$x2)
}

analyze_block_81 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_82 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_83 <- function(d) {
  table(d$g)
}

analyze_block_84 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_85 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_86 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_87 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_88 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_89 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_90 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_91 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_92 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_93 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

# ---- main ----
d <- make_data()

# Calculate the standard deviation of x1, normalized
sd_x1_norm <- analyze_block_1(d)
sd_x1_norm <- sd_x1_norm / sd(d$x1)

# Calculate the mean of x1
mean_x1 <- analyze_block_2(d)

# Calculate the standard deviation of x2
sd_x2 <- analyze_block_3(d)

# Calculate the mean of x2
mean_x2 <- analyze_block_4(d)

# Calculate the standard deviation of x3
sd_x3 <- analyze_block_5(d)

# Calculate the mean of x3
mean_x3 <- analyze_block_6(d)

# Calculate the table of group counts
group_counts <- analyze_block_7(d)

# Calculate the correlation between x1 and y
cor_x1_y <- analyze_block_8(d)

# Calculate the correlation between x2 and y
cor_x2_y <- analyze_block_9(d)

# Calculate the correlation between x3 and y
cor_x3_y <- analyze_block_10(d)

# Fit a linear model with x1 as the predictor
model_x1 <- analyze_block_11(d)

# Fit a linear model with x2 as the predictor
model_x2 <- analyze_block_12(d)

# Fit a linear model with x3 as the predictor
model_x3 <- analyze_block_13(d)

# Fit a linear model with x1 and x2 as predictors
model_x1_x2 <- analyze_block_14(d)

# Fit a linear model with x1 and x3 as predictors
model_x1_x3 <- analyze_block_15(d)

# Fit a linear model with x2 and x3 as predictors
model_x2_x3 <- analyze_block_16(d)

# Fit a linear model with x1, x2, and x3 as predictors
model_x1_x2_x3 <- analyze_block_17(d)

# Calculate the standard deviation of x1 for group A
sd_x1_A <- analyze_block_56(d)

# Calculate the standard deviation of x1 for group B
sd_x1_B <- analyze_block_57(d)

# Calculate the mean of x1 for group A
mean_x1_A <- analyze_block_58(d)

# Calculate the mean of x1 for group B
mean_x1_B <- analyze_block_59(d)

# Calculate the correlation between x1 and y
cor_x1_y <- analyze_block_60(d)

# Calculate the correlation between x2 and y
cor_x2_y <- analyze_block_61(d)

# Calculate the correlation between x3 and y
cor_x3_y <- analyze_block_62(d)

# Fit a linear model with x1 as the predictor
model_x1 <- analyze_block_63(d)

# Fit a linear model with x2 as the predictor
model_x2 <- analyze_block_64(d)

# Fit a linear model with x3 as the predictor
model_x3 <- analyze_block_65(d)

# Fit a linear model with x1 and x2 as predictors
model_x1_x2 <- analyze_block_66(d)

# Fit a linear model with x1 and x3 as predictors
model_x1_x3 <- analyze_block_67(d)

# Fit a linear model with x2 and x3 as predictors
model_x2_x3 <- analyze_block_68(d)

# Fit a linear model with x1, x2, and x3 as predictors
model_x1_x2_x3 <- analyze_block_69(d)

# Calculate the R-squared of the linear model with x1 as the predictor
r_squared_x1 <- analyze_block_70(d)

# Calculate the R-squared of the linear model with x2 as the predictor
r_squared_x2 <- analyze_block_71(d)

# Calculate the R-squared of the linear model with x3 as the predictor
r_squared_x3 <- analyze_block_72(d)

# Calculate the R-squared of the linear model with x1 and x2 as predictors
r_squared_x1_x2 <- analyze_block_73(d)

# Calculate the R-squared of the linear model with x1 and x3 as predictors
r_squared_x1_x3 <- analyze_block_74(d)

# Calculate the R-squared of the linear model with x2 and x3 as predictors
r_squared_x2_x3 <- analyze_block_75(d)

# Calculate the R-squared of the linear model with x1, x2, and x3 as predictors
r_squared_x1_x2_x3 <- analyze_block_76(d)

# Calculate the standard deviation of x1
sd_x1 <- analyze_block_77(d)

# Calculate the mean of x1
mean_x1 <- analyze_block_78(d)

# Calculate the standard deviation of x2
sd_x2 <- analyze_block_79(d)

# Calculate the mean of x2
mean_x2 <- analyze_block_80(d)

# Calculate the standard deviation of x3
sd_x3 <- analyze_block_81(d)

# Calculate the mean of x3
mean_x3 <- analyze_block_82(d)

# Calculate the table of group counts
group_counts <- analyze_block_83(d)

# Calculate the correlation between x1 and y
cor_x1_y <- analyze_block_84(d)

# Calculate the correlation between x2 and y
cor_x2_y <- analyze_block_85(d)

# Calculate the correlation between x3 and y
cor_x3_y <- analyze_block_86(d)

# Fit a linear model with x1 as the predictor
model_x1 <- analyze_block_87(d)

# Fit a linear model with x2 as the predictor
model_x2 <- analyze_block_88(d)

# Fit a linear model with x3 as the predictor
model_x3 <- analyze_block_89(d)

# Fit a linear model with x1 and x2 as predictors
model_x1_x2 <- analyze_block_90(d)

# Fit a linear model with x1 and x3 as predictors
model_x1_x3 <- analyze_block_91(d)

# Fit a linear model with x2 and x3 as predictors
model_x2_x3 <- analyze_block_92(d)

# Fit a linear model with x1, x2, and x3 as predictors
model_x1_x2_x3 <- analyze_block_93(d)
