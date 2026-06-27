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
  mean(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  summary(d$x1)
}

analyze_block_5 <- function(d) {
  hist(d$x1)
}

analyze_block_6 <- function(d) {
  mean(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_9 <- function(d) {
  summary(d$x2)
}

analyze_block_10 <- function(d) {
  hist(d$x2)
}

analyze_block_11 <- function(d) {
  mean(d$x3, na.rm = TRUE) # Compute mean of x3 with na.rm = TRUE
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_14 <- function(d) {
  summary(d$x3, na.rm = TRUE)
}

analyze_block_15 <- function(d) {
  hist(d$x3, na.rm = TRUE)
}

analyze_block_16 <- function(d) {
  mean(d$y)
}

analyze_block_17 <- function(d) {
  sd(d$y)
}

analyze_block_18 <- function(d) {
  summary(d$y)
}

analyze_block_19 <- function(d) {
  hist(d$y)
}

analyze_block_20 <- function(d) {
  nrow(d)
}

analyze_block_21 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_22 <- function(d) {
  mean(d$x1[d$x1 > 1]) # Count observations with x1 > 1
}

analyze_block_23 <- function(d) {
  sd(d$x1[d$x1 > 1])
}

analyze_block_24 <- function(d) {
  cor(d$x1[d$x1 > 1], d$y[d$x1 > 1])
}

analyze_block_25 <- function(d) {
  summary(d$x1[d$x1 > 1])
}

analyze_block_26 <- function(d) {
  hist(d$x1[d$x1 > 1])
}

analyze_block_27 <- function(d) {
  mean(d$x2[d$x2 > 1])
}

analyze_block_28 <- function(d) {
  sd(d$x2[d$x2 > 1])
}

analyze_block_29 <- function(d) {
  cor(d$x2[d$x2 > 1], d$y[d$x2 > 1])
}

analyze_block_30 <- function(d) {
  summary(d$x2[d$x2 > 1])
}

analyze_block_31 <- function(d) {
  hist(d$x2[d$x2 > 1])
}

analyze_block_32 <- function(d) {
  mean(d$y[d$y > 1])
}

analyze_block_33 <- function(d) {
  sd(d$y[d$y > 1])
}

analyze_block_34 <- function(d) {
  cor(d$y[d$y > 1], d$x1[d$y > 1])
}

analyze_block_35 <- function(d) {
  summary(d$y[d$y > 1])
}

analyze_block_36 <- function(d) {
  hist(d$y[d$y > 1])
}

analyze_block_37 <- function(d) {
  mean(d$x1)
}

analyze_block_38 <- function(d) {
  sd(d$x1)
}

analyze_block_39 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_40 <- function(d) {
  summary(d$x1)
}

analyze_block_41 <- function(d) {
  hist(d$x1)
}

analyze_block_42 <- function(d) {
  mean(d$x2)
}

analyze_block_43 <- function(d) {
  sd(d$x2)
}

analyze_block_44 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_45 <- function(d) {
  summary(d$x2)
}

analyze_block_46 <- function(d) {
  hist(d$x2)
}

analyze_block_47 <- function(d) {
  mean(d$x3, na.rm = TRUE) # Compute mean of x3 with na.rm = TRUE
}

analyze_block_48 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_49 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_50 <- function(d) {
  summary(d$x3, na.rm = TRUE)
}

analyze_block_51 <- function(d) {
  hist(d$x3, na.rm = TRUE)
}

analyze_block_52 <- function(d) {
  mean(d$y)
}

analyze_block_53 <- function(d) {
  sd(d$y)
}

analyze_block_54 <- function(d) {
  summary(d$y)
}

analyze_block_55 <- function(d) {
  hist(d$y)
}

analyze_block_56 <- function(d) {
  mean(d$x1)
}

analyze_block_57 <- function(d) {
  sd(d$x1)
}

analyze_block_58 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_59 <- function(d) {
  summary(d$x1)
}

analyze_block_60 <- function(d) {
  hist(d$x1)
}

analyze_block_61 <- function(d) {
  mean(d$x2)
}

analyze_block_62 <- function(d) {
  sd(d$x2)
}

analyze_block_63 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_64 <- function(d) {
  summary(d$x2)
}

analyze_block_65 <- function(d) {
  hist(d$x2)
}

analyze_block_66 <- function(d) {
  mean(d$x3, na.rm = TRUE) # Compute mean of x3 with na.rm = TRUE
}

analyze_block_67 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_68 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_69 <- function(d) {
  summary(d$x3, na.rm = TRUE)
}

analyze_block_70 <- function(d) {
  hist(d$x3, na.rm = TRUE)
}

analyze_block_71 <- function(d) {
  mean(d$y)
}

analyze_block_72 <- function(d) {
  sd(d$y)
}

analyze_block_73 <- function(d) {
  summary(d$y)
}

analyze_block_74 <- function(d) {
  hist(d$y)
}

analyze_block_75 <- function(d) {
  mean(d$x1)
}

analyze_block_76 <- function(d) {
  sd(d$x1)
}

analyze_block_77 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_78 <- function(d) {
  summary(d$x1)
}

analyze_block_79 <- function(d) {
  hist(d$x1)
}

analyze_block_80 <- function(d) {
  mean(d$x2)
}

analyze_block_81 <- function(d) {
  sd(d$x2)
}

analyze_block_82 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_83 <- function(d) {
  summary(d$x2)
}

analyze_block_84 <- function(d) {
  hist(d$x2)
}

analyze_block_85 <- function(d) {
  mean(d$x3, na.rm = TRUE) # Compute mean of x3 with na.rm = TRUE
}

analyze_block_86 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_87 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_88 <- function(d) {
  summary(d$x3, na.rm = TRUE)
}

analyze_block_89 <- function(d) {
  hist(d$x3, na.rm = TRUE)
}

analyze_block_90 <- function(d) {
  mean(d$y)
}

analyze_block_91 <- function(d) {
  sd(d$y)
}

analyze_block_92 <- function(d) {
  summary(d$y)
}

analyze_block_93 <- function(d) {
  hist(d$y)
}

analyze_block_94 <- function(d) {
  mean(d$x1)
}

analyze_block_95 <- function(d) {
  sd(d$x1)
}

analyze_block_96 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_97 <- function(d) {
  summary(d$x1)
}

analyze_block_98 <- function(d) {
  hist(d$x1)
}

analyze_block_99 <- function(d) {
  mean(d$x2)
}

analyze_block_100 <- function(d) {
  sd(d$x2)
}

# Standardize x1
analyze_block_101 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mean(d$x1_std)
}

analyze_block_102 <- function(d) {
  sd(d$x1_std)
}

# ---- main ----
data <- make_data()

# Example usage (run a few of the functions)
mean_x1 <- analyze_block_1(data)
print(paste("Mean of x1:", mean_x1))

mean_x3 <- analyze_block_11(data)
print(paste("Mean of x3:", mean_x3))

count_x1_gt_1 <- analyze_block_22(data)
print(paste("Count of x1 > 1:", count_x1_gt_1))
