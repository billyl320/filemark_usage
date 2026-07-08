# ---- functions ----

make_data <- function() {
  n <- sample(20:50, size = 1)
  x1 <- rnorm(n, mean = 3, sd = 2)
  x2 <- runif(n, min = -1, max = 1)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:4], size = n, replace = TRUE)
  x3 <- rnorm(n, mean = 0, sd = 1)
  x3[sample(1:n, size = floor(n * 0.2))] <- NA
  data.frame(x1 = x1, x2 = x2, y = y, g = g, x3 = x3)
}

analyze_block_1 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_2 <- function(d) {
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_3 <- function(d) {
  sd_y <- sd(d$y)
  list(sd_y = sd_y)
}

analyze_block_4 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary_m <- summary(m)$coefficients
  list(coefficients = summary_m)
}

analyze_block_6 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_7 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_8 <- function(d) {
  max_x2 <- max(d$x2)
  list(max_x2 = max_x2)
}

analyze_block_9 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_10 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_11 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_12 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_13 <- function(d) {
  max_y <- max(d$y)
  list(max_y = max_y)
}

analyze_block_14 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_15 <- function(d) {
  min_x2 <- min(d$x2)
  list(min_x2 = min_x2)
}

analyze_block_16 <- function(d) {
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_17 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_18 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_19 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_20 <- function(d) {
  max_x1 <- max(d$x1)
  list(max_x1 = max_x1)
}

analyze_block_21 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_22 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_23 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_24 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_25 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(sd_x3 = sd_x3)
}

analyze_block_26 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_27 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_28 <- function(d) {
  max_x2 <- max(d$x2)
  list(max_x2 = max_x2)
}

analyze_block_29 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_30 <- function(d) {
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_31 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_32 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_33 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_34 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_35 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_36 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_37 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_38 <- function(d) {
  max_x1 <- max(d$x1)
  list(max_x1 = max_x1)
}

analyze_block_39 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_40 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_41 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_42 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_43 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_44 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_45 <- function(d) {
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_46 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_47 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_48 <- function(d) {
  max_x2 <- max(d$x2)
  list(max_x2 = max_x2)
}

analyze_block_49 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_50 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_51 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_52 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_53 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_54 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_55 <- function(d) {
  max_y <- max(d$y)
  list(max_y = max_y)
}

analyze_block_56 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_57 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_58 <- function(d) {
  min_x2 <- min(d$x2)
  list(min_x2 = min_x2)
}

analyze_block_59 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary_m <- summary(m)$coefficients
  list(coefficients = summary_m)
}

analyze_block_61 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_62 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_63 <- function(d) {
  max_y <- max(d$y)
  list(max_y = max_y)
}

analyze_block_64 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary_m <- summary(m)$coefficients
  list(coefficients = summary_m)
}

analyze_block_66 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_67 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_68 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_69 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_70 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(sd_x3 = sd_x3)
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary_m <- summary(m)$coefficients
  list(coefficients = summary_m)
}

analyze_block_72 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_73 <- function(d) {
  max_x1 <- max(d$x1)
  list(max_x1 = max_x1)
}

analyze_block_74 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_75 <- function(d) {
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary_m <- summary(m)$coefficients
  list(coefficients = summary_m)
}

analyze_block_77 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_78 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_79 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_80 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(sd_x3 = sd_x3)
}

analyze_block_81 <- function(d) {
  group_means <- tapply(d$y, d$g, mean)
  list(group_means = group_means)
}

analyze_block_82 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_83 <- function(d) {
  max_y <- max(d$y)
  list(max_y = max_y)
}

analyze_block_84 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_85 <- function(d) {
  min_x2 <- min(d$x2)
  list(min_x2 = min_x2)
}

analyze_block_86 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_87 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_88 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_89 <- function(d) {
  max_x1 <- max(d$x1)
  list(max_x1 = max_x1)
}

analyze_block_90 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_91 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_92 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_93 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_94 <- function(d) {
  max_y <- max(d$y)
  list(max_y = max_y)
}

analyze_block_95 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3)
}

analyze_block_96 <- function(d) {
  count_x1_gt_1 <- sum(d$x1 > 1)
  list(count_x1_gt_1 = count_x1_gt_1)
}

analyze_block_97 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}

analyze_block_98 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(sd_x3 = sd_x3)
}

analyze_block_99 <- function(d) {
  max_x1 <- max(d$x1)
  list(max_x1 = max_x1)
}

analyze_block_100 <- function(d) {
  min_y <- min(d$y)
  list(min_y = min_y)
}
