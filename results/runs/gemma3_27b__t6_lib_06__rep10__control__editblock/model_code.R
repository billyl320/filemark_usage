# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rpois(n, 5)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  mean(d$x2)
}

analyze_block_5 <- function(d) {
  median(d$x2)
}

analyze_block_6 <- function(d) {
  quantile(d$x2, 0.95)
}

analyze_block_7 <- function(d) {
  table(d$x3 > 5)
}

analyze_block_8 <- function(d) {
  sum(d$x3 > 5)
}

analyze_block_9 <- function(d) {
  mean(d$y)
}

analyze_block_10 <- function(d) {
  sd(d$y)
}

analyze_block_11 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_12 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_13 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_14 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_15 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_16 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_17 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_18 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_19 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_20 <- function(d) {
  boxplot(d$x1)
}

analyze_block_21 <- function(d) {
  boxplot(d$x2)
}

analyze_block_22 <- function(d) {
  boxplot(d$x3)
}

analyze_block_23 <- function(d) {
  pairs(d)
}

analyze_block_24 <- function(d) {
  d$x4 <- d$x1 * d$x2
  cor(d$x4, d$y)
}

analyze_block_25 <- function(d) {
  d$x5 <- d$x1 + d$x2
  cor(d$x5, d$y)
}

analyze_block_26 <- function(d) {
  d$x6 <- d$x1 - d$x2
  cor(d$x6, d$y)
}

analyze_block_27 <- function(d) {
  d$x7 <- d$x1 / d$x2
  cor(d$x7, d$y)
}

analyze_block_28 <- function(d) {
  d$x8 <- d$x2 / d$x1
  cor(d$x8, d$y)
}

analyze_block_29 <- function(d) {
  d$x9 <- d$x1^2
  cor(d$x9, d$y)
}

analyze_block_30 <- function(d) {
  d$x10 <- d$x2^2
  cor(d$x10, d$y)
}

analyze_block_31 <- function(d) {
  d$x11 <- d$x3^2
  cor(d$x11, d$y)
}

analyze_block_32 <- function(d) {
  d$x12 <- log(d$x1)
  cor(d$x12, d$y)
}

analyze_block_33 <- function(d) {
  d$x13 <- log(d$x2)
  cor(d$x13, d$y)
}

analyze_block_34 <- function(d) {
  d$x14 <- log(d$x3)
  cor(d$x14, d$y)
}

analyze_block_35 <- function(d) {
  d$x15 <- exp(d$x1)
  cor(d$x15, d$y)
}

analyze_block_36 <- function(d) {
  d$x16 <- exp(d$x2)
  cor(d$x16, d$y)
}

analyze_block_37 <- function(d) {
  d$x17 <- exp(d$x3)
  cor(d$x17, d$y)
}

analyze_block_38 <- function(d) {
  d$x18 <- sqrt(d$x1)
  cor(d$x18, d$y)
}

analyze_block_39 <- function(d) {
  d$x19 <- sqrt(d$x2)
  cor(d$x19, d$y)
}

analyze_block_40 <- function(d) {
  d$x20 <- sqrt(d$x3)
  cor(d$x20, d$y)
}

analyze_block_41 <- function(d) {
  d$x21 <- 1/d$x1
  cor(d$x21, d$y)
}

analyze_block_42 <- function(d) {
  d$x22 <- 1/d$x2
  cor(d$x22, d$y)
}

analyze_block_43 <- function(d) {
  d$x23 <- 1/d$x3
  cor(d$x23, d$y)
}

analyze_block_44 <- function(d) {
  d$x24 <- sin(d$x1)
  cor(d$x24, d$y)
}

analyze_block_45 <- function(d) {
  d$x25 <- cos(d$x1)
  cor(d$x25, d$y)
}

analyze_block_46 <- function(d) {
  d$x26 <- sin(d$x2)
  cor(d$x26, d$y)
}

analyze_block_47 <- function(d) {
  d$x27 <- cos(d$x2)
  cor(d$x27, d$y)
}

analyze_block_48 <- function(d) {
  d$x28 <- sin(d$x3)
  cor(d$x28, d$y)
}

analyze_block_49 <- function(d) {
  d$x29 <- cos(d$x3)
  cor(d$x29, d$y)
}

analyze_block_50 <- function(d) {
  d$x30 <- abs(d$x1)
  cor(d$x30, d$y)
}

analyze_block_51 <- function(d) {
  d$x31 <- abs(d$x2)
  cor(d$x31, d$y)
}

analyze_block_52 <- function(d) {
  d$x32 <- abs(d$x3)
  cor(d$x32, d$y)
}

analyze_block_53 <- function(d) {
  d$x33 <- round(d$x1)
  cor(d$x33, d$y)
}

analyze_block_54 <- function(d) {
  d$x34 <- round(d$x2)
  cor(d$x34, d$y)
}

analyze_block_55 <- function(d) {
  d$x35 <- round(d$x3)
  cor(d$x35, d$y)
}

analyze_block_56 <- function(d) {
  summary(d$x1)
}

analyze_block_57 <- function(d) {
  sd(d$x1)
}

analyze_block_58 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_59 <- function(d) {
  mean(d$x2)
}

analyze_block_60 <- function(d) {
  median(d$x2)
}

analyze_block_61 <- function(d) {
  quantile(d$x2, 0.95)
}

analyze_block_62 <- function(d) {
  table(d$x3 > 5)
}

analyze_block_63 <- function(d) {
  sum(d$x3 > 5)
}

analyze_block_64 <- function(d) {
  mean(d$y)
}

analyze_block_65 <- function(d) {
  sd(d$y)
}

analyze_block_66 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_67 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_68 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_69 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_70 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_71 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_72 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_73 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_74 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_75 <- function(d) {
  boxplot(d$x1)
}

analyze_block_76 <- function(d) {
  boxplot(d$x2)
}

analyze_block_77 <- function(d) {
  boxplot(d$x3)
}

analyze_block_78 <- function(d) {
  pairs(d)
}

analyze_block_79 <- function(d) {
  d$x4 <- d$x1 * d$x2
  cor(d$x4, d$y)
}

analyze_block_80 <- function(d) {
  d$x5 <- d$x1 + d$x2
  cor(d$x5, d$y)
}

analyze_block_81 <- function(d) {
  d$x6 <- d$x1 - d$x2
  cor(d$x6, d$y)
}

analyze_block_82 <- function(d) {
  d$x7 <- d$x1 / d$x2
  cor(d$x7, d$y)
}

analyze_block_83 <- function(d) {
  d$x8 <- d$x2 / d$x1
  cor(d$x8, d$y)
}

analyze_block_84 <- function(d) {
  d$x9 <- d$x1^2
  cor(d$x9, d$y)
}

analyze_block_85 <- function(d) {
  d$x10 <- d$x2^2
  cor(d$x10, d$y)
}

analyze_block_86 <- function(d) {
  d$x11 <- d$x3^2
  cor(d$x11, d$y)
}

analyze_block_87 <- function(d) {
  d$x12 <- log(d$x1)
  cor(d$x12, d$y)
}

analyze_block_88 <- function(d) {
  d$x13 <- log(d$x2)
  cor(d$x13, d$y)
}

analyze_block_89 <- function(d) {
  d$x14 <- log(d$x3)
  cor(d$x14, d$y)
}

analyze_block_90 <- function(d) {
  d$x15 <- exp(d$x1)
  cor(d$x15, d$y)
}

analyze_block_91 <- function(d) {
  d$x16 <- exp(d$x2)
  cor(d$x16, d$y)
}

analyze_block_92 <- function(d) {
  d$x17 <- exp(d$x3)
  cor(d$x17, d$y)
}

analyze_block_93 <- function(d) {
  d$x18 <- sqrt(d$x1)
  cor(d$x18, d$y)
}

analyze_block_94 <- function(d) {
  d$x19 <- sqrt(d$x2)
  cor(d$x19, d$y)
}

analyze_block_95 <- function(d) {
  d$x20 <- sqrt(d$x3)
  cor(d$x20, d$y)
}

analyze_block_96 <- function(d) {
  d$x21 <- 1/d$x1
  cor(d$x21, d$y)
}

analyze_block_97 <- function(d) {
  d$x22 <- 1/d$x2
  cor(d$x22, d$y)
}

analyze_block_98 <- function(d) {
  d$x23 <- 1/d$x3
  cor(d$x23, d$y)
}

analyze_block_99 <- function(d) {
  d$x24 <- sin(d$x1)
  cor(d$x24, d$y)
}

analyze_block_100 <- function(d) {
  d$x25 <- cos(d$x1)
  cor(d$x25, d$y)
}

# ---- main ----
data <- make_data()

# Count the number of values in x1 greater than 0
count_positive_x1 <- sum(data$x1 > 0)
print(paste("Number of values in x1 greater than 0:", count_positive_x1))

# Calculate the standardized x1 (z-score)
data$x1_standardized <- (data$x1 - mean(data$x1)) / sd(data$x1)

# Count the number of standardized x1 values greater than 1
count_standardized_x1_gt_1 <- sum(data$x1_standardized > 1)
print(paste("Number of standardized x1 values greater than 1:", count_standardized_x1_gt_1))

# Calculate the mean of x3, handling missing values
mean_x3 <- mean(data$x3, na.rm = TRUE)
print(paste("Mean of x3 (handling missing values):", mean_x3))
