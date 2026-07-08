# ---- helper ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_4 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_7 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # Fixed: use sd instead of var
  list(sd_z = sd(z))
}
analyze_block_8 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_9 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}
analyze_block_10 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}
analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(beta1 = coef(m)[2])
}
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(beta2 = coef(m)[3])
}
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(sigma = summary(m)$sigma)
}
analyze_block_15 <- function(d) {
  list(n = nrow(d))
}
analyze_block_16 <- function(d) {
  list(p = ncol(d))
}
analyze_block_17 <- function(d) {
  list(n_x1_positive = sum(d$x1 > 0))
}
analyze_block_18 <- function(d) {
  list(n_x2_positive = sum(d$x2 > 0))
}
analyze_block_19 <- function(d) {
  list(n_y_positive = sum(d$y > 0))
}
analyze_block_20 <- function(d) {
  list(n_x1_negative = sum(d$x1 < 0))
}
analyze_block_21 <- function(d) {
  list(n_x2_negative = sum(d$x2 < 0))
}
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: count x1 > 1, not x1 > 0
  list(n_x1_greater_than_one = cnt)
}
analyze_block_23 <- function(d) {
  list(n_x2_greater_than_one = sum(d$x2 > 1))
}
analyze_block_24 <- function(d) {
  list(n_y_greater_than_one = sum(d$y > 1))
}
analyze_block_25 <- function(d) {
  list(n_x1_between_neg_one_and_one = sum(d$x1 > -1 & d$x1 < 1))
}
analyze_block_26 <- function(d) {
  list(n_x2_between_neg_one_and_one = sum(d$x2 > -1 & d$x2 < 1))
}
analyze_block_27 <- function(d) {
  list(n_y_between_neg_one_and_one = sum(d$y > -1 & d$y < 1))
}
analyze_block_28 <- function(d) {
  list(n_x1_greater_than_two = sum(d$x1 > 2))
}
analyze_block_29 <- function(d) {
  list(n_x2_greater_than_two = sum(d$x2 > 2))
}
analyze_block_30 <- function(d) {
  list(n_y_greater_than_two = sum(d$y > 2))
}
analyze_block_31 <- function(d) {
  list(n_x1_less_than_neg_two = sum(d$x1 < -2))
}
analyze_block_32 <- function(d) {
  list(n_x2_less_than_neg_two = sum(d$x2 < -2))
}
analyze_block_33 <- function(d) {
  list(n_y_less_than_neg_two = sum(d$y < -2))
}
analyze_block_34 <- function(d) {
  list(n_x1_greater_than_three = sum(d$x1 > 3))
}
analyze_block_35 <- function(d) {
  list(n_x2_greater_than_three = sum(d$x2 > 3))
}
analyze_block_36 <- function(d) {
  list(n_y_greater_than_three = sum(d$y > 3))
}
analyze_block_37 <- function(d) {
  list(n_x1_less_than_neg_three = sum(d$x1 < -3))
}
analyze_block_38 <- function(d) {
  list(n_x2_less_than_neg_three = sum(d$x2 < -3))
}
analyze_block_39 <- function(d) {
  list(n_y_less_than_neg_three = sum(d$y < -3))
}
analyze_block_40 <- function(d) {
  list(n_x1_greater_than_four = sum(d$x1 > 4))
}
analyze_block_41 <- function(d) {
  list(n_x2_greater_than_four = sum(d$x2 > 4))
}
analyze_block_42 <- function(d) {
  list(n_y_greater_than_four = sum(d$y > 4))
}
analyze_block_43 <- function(d) {
  list(n_x1_less_than_neg_four = sum(d$x1 < -4))
}
analyze_block_44 <- function(d) {
  list(n_x2_less_than_neg_four = sum(d$x2 < -4))
}
analyze_block_45 <- function(d) {
  list(n_y_less_than_neg_four = sum(d$y < -4))
}
analyze_block_46 <- function(d) {
  list(n_x1_greater_than_five = sum(d$x1 > 5))
}
analyze_block_47 <- function(d) {
  list(n_x2_greater_than_five = sum(d$x2 > 5))
}
analyze_block_48 <- function(d) {
  list(n_y_greater_than_five = sum(d$y > 5))
}
analyze_block_49 <- function(d) {
  list(n_x1_less_than_neg_five = sum(d$x1 < -5))
}
analyze_block_50 <- function(d) {
  list(n_x2_less_than_neg_five = sum(d$x2 < -5))
}
analyze_block_51 <- function(d) {
  list(n_y_less_than_neg_five = sum(d$y < -5))
}
analyze_block_52 <- function(d) {
  list(n_x1_greater_than_six = sum(d$x1 > 6))
}
analyze_block_53 <- function(d) {
  list(n_x2_greater_than_six = sum(d$x2 > 6))
}
analyze_block_54 <- function(d) {
  list(n_y_greater_than_six = sum(d$y > 6))
}
analyze_block_55 <- function(d) {
  list(n_x1_less_than_neg_six = sum(d$x1 < -6))
}
analyze_block_56 <- function(d) {
  list(n_x2_less_than_neg_six = sum(d$x2 < -6))
}
analyze_block_57 <- function(d) {
  list(n_y_less_than_neg_six = sum(d$y < -6))
}
analyze_block_58 <- function(d) {
  list(n_x1_greater_than_seven = sum(d$x1 > 7))
}
analyze_block_59 <- function(d) {
  list(n_x2_greater_than_seven = sum(d$x2 > 7))
}
analyze_block_60 <- function(d) {
  list(n_y_greater_than_seven = sum(d$y > 7))
}
analyze_block_61 <- function(d) {
  list(n_x1_less_than_neg_seven = sum(d$x1 < -7))
}
analyze_block_62 <- function(d) {
  list(n_x2_less_than_neg_seven = sum(d$x2 < -7))
}
analyze_block_63 <- function(d) {
  list(n_y_less_than_neg_seven = sum(d$y < -7))
}
analyze_block_64 <- function(d) {
  list(n_x1_greater_than_eight = sum(d$x1 > 8))
}
analyze_block_65 <- function(d) {
  list(n_x2_greater_than_eight = sum(d$x2 > 8))
}
analyze_block_66 <- function(d) {
  list(n_y_greater_than_eight = sum(d$y > 8))
}
analyze_block_67 <- function(d) {
  list(n_x1_less_than_neg_eight = sum(d$x1 < -8))
}
analyze_block_68 <- function(d) {
  list(n_x2_less_than_neg_eight = sum(d$x2 < -8))
}
analyze_block_69 <- function(d) {
  list(n_y_less_than_neg_eight = sum(d$y < -8))
}
analyze_block_70 <- function(d) {
  list(n_x1_greater_than_nine = sum(d$x1 > 9))
}
analyze_block_71 <- function(d) {
  list(n_x2_greater_than_nine = sum(d$x2 > 9))
}
analyze_block_72 <- function(d) {
  list(n_y_greater_than_nine = sum(d$y > 9))
}
analyze_block_73 <- function(d) {
  list(n_x1_less_than_neg_nine = sum(d$x1 < -9))
}
analyze_block_74 <- function(d) {
  list(n_x2_less_than_neg_nine = sum(d$x2 < -9))
}
analyze_block_75 <- function(d) {
  list(n_y_less_than_neg_nine = sum(d$y < -9))
}
analyze_block_76 <- function(d) {
  list(n_x1_greater_than_ten = sum(d$x1 > 10))
}
analyze_block_77 <- function(d) {
  list(n_x2_greater_than_ten = sum(d$x2 > 10))
}
analyze_block_78 <- function(d) {
  list(n_y_greater_than_ten = sum(d$y > 10))
}
analyze_block_79 <- function(d) {
  list(n_x1_less_than_neg_ten = sum(d$x1 < -10))
}
analyze_block_80 <- function(d) {
  list(n_x2_less_than_neg_ten = sum(d$x2 < -10))
}
analyze_block_81 <- function(d) {
  list(n_y_less_than_neg_ten = sum(d$y < -10))
}
analyze_block_82 <- function(d) {
  list(n_x1_greater_than_fifteen = sum(d$x1 > 15))
}
analyze_block_83 <- function(d) {
  list(n_x2_greater_than_fifteen = sum(d$x2 > 15))
}
analyze_block_84 <- function(d) {
  list(n_y_greater_than_fifteen = sum(d$y > 15))
}
analyze_block_85 <- function(d) {
  list(n_x1_less_than_neg_fifteen = sum(d$x1 < -15))
}
analyze_block_86 <- function(d) {
  list(n_x2_less_than_neg_fifteen = sum(d$x2 < -15))
}
analyze_block_87 <- function(d) {
  list(n_y_less_than_neg_fifteen = sum(d$y < -15))
}
analyze_block_88 <- function(d) {
  list(n_x1_greater_than_twenty = sum(d$x1 > 20))
}
analyze_block_89 <- function(d) {
  list(n_x2_greater_than_twenty = sum(d$x2 > 20))
}
analyze_block_90 <- function(d) {
  list(n_y_greater_than_twenty = sum(d$y > 20))
}
analyze_block_91 <- function(d) {
  list(n_x1_less_than_neg_twenty = sum(d$x1 < -20))
}
analyze_block_92 <- function(d) {
  list(n_x2_less_than_neg_twenty = sum(d$x2 < -20))
}
analyze_block_93 <- function(d) {
  list(n_y_less_than_neg_twenty = sum(d$y < -20))
}
analyze_block_94 <- function(d) {
  list(n_x1_greater_than_thirty = sum(d$x1 > 30))
}
analyze_block_95 <- function(d) {
  list(n_x2_greater_than_thirty = sum(d$x2 > 30))
}
analyze_block_96 <- function(d) {
  list(n_y_greater_than_thirty = sum(d$y > 30))
}
analyze_block_97 <- function(d) {
  list(n_x1_less_than_neg_thirty = sum(d$x1 < -30))
}
analyze_block_98 <- function(d) {
  list(n_x2_less_than_neg_thirty = sum(d$x2 < -30))
}
analyze_block_99 <- function(d) {
  list(n_y_less_than_neg_thirty = sum(d$y < -30))
}
analyze_block_100 <- function(d) {
  list(n_x1_greater_than_fifty = sum(d$x1 > 50))
}
analyze_block_101 <- function(d) {
  list(n_x2_greater_than_fifty = sum(d$x2 > 50))
}
analyze_block_102 <- function(d) {
  list(n_y_greater_than_fifty = sum(d$y > 50))
}
analyze_block_103 <- function(d) {
  list(n_x1_less_than_neg_fifty = sum(d$x1 < -50))
}
analyze_block_104 <- function(d) {
  list(n_x2_less_than_neg_fifty = sum(d$x2 < -50))
}
analyze_block_105 <- function(d) {
  list(n_y_less_than_neg_fifty = sum(d$y < -50))
}

# ---- driver ----
d <- make_data()

# Run all analysis blocks
results <- list()
for (i in 1:105) {
  block_name <- paste0("analyze_block_", i)
  results[[i]] <- do.call(block_name, list(d))
}

# Print results
print(results)
