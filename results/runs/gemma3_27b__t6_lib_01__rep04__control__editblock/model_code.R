# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 1)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) { list(summary(d$x1)) }
analyze_block_2 <- function(d) { list(summary(d$x2)) }
analyze_block_3 <- function(d) { list(summary(d$x3)) }
analyze_block_4 <- function(d) { list(summary(d$y)) }
analyze_block_5 <- function(d) { list(summary(d$g)) }
analyze_block_6 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_7 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_8 <- function(d) { list(cor(d$x3, d$y)) }
analyze_block_9 <- function(d) { list(table(d$g)) }
analyze_block_10 <- function(d) { list(mean(d$x1[d$g == "A"])) }
analyze_block_11 <- function(d) { list(mean(d$x1[d$g == "B"])) }
analyze_block_12 <- function(d) { list(mean(d$x1[d$g == "C"])) }
analyze_block_13 <- function(d) { list(mean(d$x2[d$g == "A"])) }
analyze_block_14 <- function(d) { list(mean(d$x2[d$g == "B"])) }
analyze_block_15 <- function(d) { list(mean(d$x2[d$g == "C"])) }
analyze_block_16 <- function(d) { list(mean(d$x3[d$g == "A"])) }
analyze_block_17 <- function(d) { list(mean(d$x3[d$g == "B"])) }
analyze_block_18 <- function(d) { list(mean(d$x3[d$g == "C"])) }
analyze_block_19 <- function(d) { list(mean(d$y[d$g == "A"])) }
analyze_block_20 <- function(d) { list(mean(d$y[d$g == "B"])) }
analyze_block_21 <- function(d) { list(mean(d$y[d$g == "C"])) }
analyze_block_22 <- function(d) { list(sd(d$x1)) }
analyze_block_23 <- function(d) { list(sd(d$x2)) }
analyze_block_24 <- function(d) { list(sd(d$x3)) }
analyze_block_25 <- function(d) { list(sd(d$y)) }
analyze_block_26 <- function(d) { list(quantile(d$x1, 0.25)) }
analyze_block_27 <- function(d) { list(quantile(d$x1, 0.75)) }
analyze_block_28 <- function(d) { list(quantile(d$x2, 0.25)) }
analyze_block_29 <- function(d) { list(quantile(d$x2, 0.75)) }
analyze_block_30 <- function(d) { list(quantile(d$x3, 0.25)) }
analyze_block_31 <- function(d) { list(quantile(d$x3, 0.75)) }
analyze_block_32 <- function(d) { list(quantile(d$y, 0.25)) }
analyze_block_33 <- function(d) { list(quantile(d$y, 0.75)) }
analyze_block_34 <- function(d) { list(sum(d$x1 > 1)) }
analyze_block_35 <- function(d) { list(sum(d$x2 > 1)) }
analyze_block_36 <- function(d) { list(sum(d$x3 > 1)) }
analyze_block_37 <- function(d) { list(sum(d$y > 1)) }
analyze_block_38 <- function(d) { list(tapply(d$y, d$g, mean)) }
analyze_block_39 <- function(d) { list(tapply(d$x1, d$g, mean)) }
analyze_block_40 <- function(d) { list(tapply(d$x2, d$g, mean)) }
analyze_block_41 <- function(d) { list(tapply(d$x3, d$g, mean)) }
analyze_block_42 <- function(d) { list(lm(y ~ x1 + x2, data = d)) }
analyze_block_43 <- function(d) { list(lm(y ~ x1 + x3, data = d)) }
analyze_block_44 <- function(d) { list(lm(y ~ x2 + x3, data = d)) }
analyze_block_45 <- function(d) { list(lm(y ~ x1 + x2 + x3, data = d)) }
analyze_block_46 <- function(d) { list(lm(x1 ~ x2 + x3, data = d)) }
analyze_block_47 <- function(d) { list(lm(x2 ~ x1 + x3, data = d)) }
analyze_block_48 <- function(d) { list(lm(x3 ~ x1 + x2, data = d)) }
analyze_block_49 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_50 <- function(d) { list(summary(lm(y ~ x1 + x3, data = d))) }
analyze_block_51 <- function(d) { list(summary(lm(y ~ x2 + x3, data = d))) }
analyze_block_52 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_53 <- function(d) { list(summary(lm(x1 ~ x2 + x3, data = d))) }
analyze_block_54 <- function(d) { list(summary(lm(x2 ~ x1 + x3, data = d))) }
analyze_block_55 <- function(d) { list(summary(lm(x3 ~ x1 + x2, data = d))) }
analyze_block_56 <- function(d) { list(plot(d$x1, d$y)) }
analyze_block_57 <- function(d) { list(plot(d$x2, d$y)) }
analyze_block_58 <- function(d) { list(plot(d$x3, d$y)) }
analyze_block_59 <- function(d) { list(plot(d$x1, d$x2)) }
analyze_block_60 <- function(d) { list(plot(d$x1, d$x3)) }
analyze_block_61 <- function(d) { list(plot(d$x2, d$x3)) }
analyze_block_62 <- function(d) { list(hist(d$x1)) }
analyze_block_63 <- function(d) { list(hist(d$x2)) }
analyze_block_64 <- function(d) { list(hist(d$x3)) }
analyze_block_65 <- function(d) { list(hist(d$y)) }
analyze_block_66 <- function(d) { list(boxplot(x1 ~ g, data = d)) }
analyze_block_67 <- function(d) { list(boxplot(x2 ~ g, data = d)) }
analyze_block_68 <- function(d) { list(boxplot(x3 ~ g, data = d)) }
analyze_block_69 <- function(d) { list(boxplot(y ~ g, data = d)) }
analyze_block_70 <- function(d) {
  # Calculate the mean of x1, standardized by subtracting the mean and dividing by the standard deviation
  mean_x1_standardized <- mean((d$x1 - mean(d$x1)) / sd(d$x1))
  list(mean_x1_standardized)
}
analyze_block_71 <- function(d) {
  # Calculate the mean of x2, standardized by subtracting the mean and dividing by the standard deviation
  mean_x2_standardized <- mean((d$x2 - mean(d$x2)) / sd(d$x2))
  list(mean_x2_standardized)
}
analyze_block_72 <- function(d) {
  # Calculate the mean of x3, standardized by subtracting the mean and dividing by the standard deviation
  mean_x3_standardized <- mean((d$x3 - mean(d$x3)) / sd(d$x3))
  list(mean_x3_standardized)
}
analyze_block_73 <- function(d) {
  # Calculate the mean of y, standardized by subtracting the mean and dividing by the standard deviation
  mean_y_standardized <- mean((d$y - mean(d$y)) / sd(d$y))
  list(mean_y_standardized)
}
analyze_block_74 <- function(d) {
  # Calculate the number of observations where x1 is greater than 1
  sum_x1_greater_than_1 <- sum(d$x1 > 1)
  list(sum_x1_greater_than_1)
}
analyze_block_75 <- function(d) {
  # Calculate the number of observations where x2 is greater than 1
  sum_x2_greater_than_1 <- sum(d$x2 > 1)
  list(sum_x2_greater_than_1)
}
analyze_block_76 <- function(d) {
  # Calculate the number of observations where x3 is greater than 1
  sum_x3_greater_than_1 <- sum(d$x3 > 1)
  list(sum_x3_greater_than_1)
}
analyze_block_77 <- function(d) {
  # Calculate the number of observations where y is greater than 1
  sum_y_greater_than_1 <- sum(d$y > 1)
  list(sum_y_greater_than_1)
}
analyze_block_78 <- function(d) {
  # Calculate the mean of y, grouped by g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g)
}
analyze_block_79 <- function(d) {
  # Calculate the mean of x1, grouped by g
  mean_x1_by_g <- tapply(d$x1, d$g, mean)
  list(mean_x1_by_g)
}
analyze_block_80 <- function(d) {
  # Calculate the mean of x2, grouped by g
  mean_x2_by_g <- tapply(d$x2, d$g, mean)
  list(mean_x2_by_g)
}
analyze_block_81 <- function(d) {
  # Calculate the mean of x3, grouped by g
  mean_x3_by_g <- tapply(d$x3, d$g, mean)
  list(mean_x3_by_g)
}
analyze_block_82 <- function(d) {
  # Fit a linear model of y ~ x1 + x2
  linear_model <- lm(y ~ x1 + x2, data = d)
  list(linear_model)
}
analyze_block_83 <- function(d) {
  # Fit a linear model of y ~ x1 + x3
  linear_model <- lm(y ~ x1 + x3, data = d)
  list(linear_model)
}
analyze_block_84 <- function(d) {
  # Fit a linear model of y ~ x2 + x3
  linear_model <- lm(y ~ x2 + x3, data = d)
  list(linear_model)
}
analyze_block_85 <- function(d) {
  # Fit a linear model of y ~ x1 + x2 + x3
  linear_model <- lm(y ~ x1 + x2 + x3, data = d)
  list(linear_model)
}
analyze_block_86 <- function(d) {
  # Fit a linear model of x1 ~ x2 + x3
  linear_model <- lm(x1 ~ x2 + x3, data = d)
  list(linear_model)
}
analyze_block_87 <- function(d) {
  # Fit a linear model of x2 ~ x1 + x3
  linear_model <- lm(x2 ~ x1 + x3, data = d)
  list(linear_model)
}
analyze_block_88 <- function(d) {
  # Fit a linear model of x3 ~ x1 + x2
  linear_model <- lm(x3 ~ x1 + x2, data = d)
  list(linear_model)
}
analyze_block_89 <- function(d) {
  # Summarize a linear model of y ~ x1 + x2
  linear_model <- lm(y ~ x1 + x2, data = d)
  list(summary(linear_model))
}
analyze_block_90 <- function(d) {
  # Summarize a linear model of y ~ x1 + x3
  linear_model <- lm(y ~ x1 + x3, data = d)
  list(summary(linear_model))
}
analyze_block_91 <- function(d) {
  # Summarize a linear model of y ~ x2 + x3
  linear_model <- lm(y ~ x2 + x3, data = d)
  list(summary(linear_model))
}
analyze_block_92 <- function(d) {
  # Summarize a linear model of y ~ x1 + x2 + x3
  linear_model <- lm(y ~ x1 + x2 + x3, data = d)
  list(summary(linear_model))
}
analyze_block_93 <- function(d) {
  # Summarize a linear model of x1 ~ x2 + x3
  linear_model <- lm(x1 ~ x2 + x3, data = d)
  list(summary(linear_model))
}
analyze_block_94 <- function(d) {
  # Summarize a linear model of x2 ~ x1 + x3
  linear_model <- lm(x2 ~ x1 + x3, data = d)
  list(summary(linear_model))
}
analyze_block_95 <- function(d) {
  # Summarize a linear model of x3 ~ x1 + x2
  linear_model <- lm(x3 ~ x1 + x2, data = d)
  list(summary(linear_model))
}
analyze_block_96 <- function(d) { list(plot(d$x1, d$y)) }
analyze_block_97 <- function(d) { list(plot(d$x2, d$y)) }
analyze_block_98 <- function(d) { list(plot(d$x3, d$y)) }
analyze_block_99 <- function(d) { list(plot(d$x1, d$x2)) }
analyze_block_100 <- function(d) { list(plot(d$x1, d$x3)) }

# ---- main ----
d <- make_data()

results <- list()
results[[1]] <- analyze_block_1(d)
results[[2]] <- analyze_block_2(d)
results[[3]] <- analyze_block_3(d)
results[[4]] <- analyze_block_4(d)
results[[5]] <- analyze_block_5(d)
results[[6]] <- analyze_block_6(d)
results[[7]] <- analyze_block_7(d)
results[[8]] <- analyze_block_8(d)
results[[9]] <- analyze_block_9(d)
results[[10]] <- analyze_block_10(d)
results[[11]] <- analyze_block_11(d)
results[[12]] <- analyze_block_12(d)
results[[13]] <- analyze_block_13(d)
results[[14]] <- analyze_block_14(d)
results[[15]] <- analyze_block_15(d)
results[[16]] <- analyze_block_16(d)
results[[17]] <- analyze_block_17(d)
results[[18]] <- analyze_block_18(d)
results[[19]] <- analyze_block_19(d)
results[[20]] <- analyze_block_20(d)
results[[21]] <- analyze_block_70(d)
results[[22]] <- analyze_block_71(d)
results[[23]] <- analyze_block_72(d)
results[[24]] <- analyze_block_73(d)
results[[25]] <- analyze_block_74(d)
results[[26]] <- analyze_block_75(d)
results[[27]] <- analyze_block_76(d)
results[[28]] <- analyze_block_77(d)
results[[29]] <- analyze_block_78(d)
results[[30]] <- analyze_block_79(d)
results[[31]] <- analyze_block_80(d)
results[[32]] <- analyze_block_81(d)
results[[33]] <- analyze_block_82(d)
results[[34]] <- analyze_block_83(d)
results[[35]] <- analyze_block_84(d)
results[[36]] <- analyze_block_85(d)
results[[37]] <- analyze_block_86(d)
results[[38]] <- analyze_block_87(d)
results[[39]] <- analyze_block_88(d)
results[[40]] <- analyze_block_89(d)
results[[41]] <- analyze_block_90(d)
results[[42]] <- analyze_block_91(d)
results[[43]] <- analyze_block_92(d)
results[[44]] <- analyze_block_93(d)
results[[45]] <- analyze_block_94(d)
results[[46]] <- analyze_block_95(d)
results[[47]] <- analyze_block_96(d)
results[[48]] <- analyze_block_97(d)
results[[49]] <- analyze_block_98(d)
results[[50]] <- analyze_block_99(d)
results[[51]] <- analyze_block_100(d)

print(results)
