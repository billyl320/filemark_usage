# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

analyze_block_1 <- function(d) {
  sd(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$x2)
}

analyze_block_3 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_7 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_14 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_15 <- function(d) {
  sd(d$x1)
}

analyze_block_16 <- function(d) {
  mean(d$x2)
}

analyze_block_17 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  table(d$g)
}

analyze_block_19 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_20 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_21 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_29 <- function(d) {
  sd(d$x1)
}

analyze_block_30 <- function(d) {
  mean(d$x2)
}

analyze_block_31 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_32 <- function(d) {
  table(d$g)
}

analyze_block_33 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_34 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_35 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_37 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_38 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_40 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_42 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_43 <- function(d) {
  sd(d$x1)
}

analyze_block_44 <- function(d) {
  mean(d$x2)
}

analyze_block_45 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_46 <- function(d) {
  table(d$g)
}

analyze_block_47 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_48 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_49 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_50 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_51 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_52 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_56 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_57 <- function(d) {
  sd(d$x1)
}

analyze_block_58 <- function(d) {
  mean(d$x2)
}

analyze_block_59 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
  table(d$g)
}

analyze_block_61 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_62 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_63 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_64 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_65 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_66 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_67 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_68 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_69 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_70 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_71 <- function(d) {
  sd(d$x1)
}

analyze_block_72 <- function(d) {
  mean(d$x2)
}

analyze_block_73 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
  table(d$g)
}

analyze_block_75 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_76 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_77 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_78 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_79 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_80 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_81 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_82 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_83 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_84 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_85 <- function(d) {
  sd(d$x1)
}

analyze_block_86 <- function(d) {
  mean(d$x2)
}

analyze_block_87 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_88 <- function(d) {
  table(d$g)
}

analyze_block_89 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_90 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_91 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_92 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_93 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_94 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_95 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_96 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_97 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_98 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_99 <- function(d) {
  sd(d$x1)
}

analyze_block_100 <- function(d) {
  mean(d$x2)
}

# ---- main ----
d <- make_data()

# Calculate standard deviation of x1
sd_x1 <- analyze_block_1(d)
print(paste("Standard deviation of x1:", sd_x1))

# Calculate mean of x2
mean_x2 <- analyze_block_2(d)
print(paste("Mean of x2:", mean_x2))

# Calculate standard deviation of x3
sd_x3 <- analyze_block_3(d)
print(paste("Standard deviation of x3:", sd_x3))

# Calculate table of g
table_g <- analyze_block_4(d)
print("Table of g:")
print(table_g)

# Calculate correlation between x1 and y
cor_x1_y <- analyze_block_5(d)
print(paste("Correlation between x1 and y:", cor_x1_y))

# Calculate correlation between x2 and y
cor_x2_y <- analyze_block_6(d)
print(paste("Correlation between x2 and y:", cor_x2_y))

# Calculate correlation between x3 and y
cor_x3_y <- analyze_block_7(d)
print(paste("Correlation between x3 and y:", cor_x3_y))

# Calculate summary of linear model with y ~ x1
lm_x1 <- analyze_block_8(d)
print("Summary of linear model with y ~ x1:")
print(lm_x1)

# Calculate summary of linear model with y ~ x2
lm_x2 <- analyze_block_9(d)
print("Summary of linear model with y ~ x2:")
print(lm_x2)

# Calculate summary of linear model with y ~ x3
lm_x3 <- analyze_block_10(d)
print("Summary of linear model with y ~ x3:")
print(lm_x3)

# Calculate summary of linear model with y ~ x1 + x2
lm_x1_x2 <- analyze_block_11(d)
print("Summary of linear model with y ~ x1 + x2:")
print(lm_x1_x2)

# Calculate summary of linear model with y ~ x1 + x3
lm_x1_x3 <- analyze_block_12(d)
print("Summary of linear model with y ~ x1 + x3:")
print(lm_x1_x3)

# Calculate summary of linear model with y ~ x2 + x3
lm_x2_x3 <- analyze_block_13(d)
print("Summary of linear model with y ~ x2 + x3:")
print(lm_x2_x3)

# Calculate summary of linear model with y ~ x1 + x2 + x3
lm_x1_x2_x3 <- analyze_block_14(d)
print("Summary of linear model with y ~ x1 + x2 + x3:")
print(lm_x1_x2_x3)
