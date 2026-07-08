# ---- make_data.R ----

make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(LETTERS[1:4], n, replace = TRUE)
  data.frame(y, x1, x2, g)
}

# ---- analyze_block_1.R ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)    # [block 1]
  summary(m)
}

# ---- analyze_block_2.R ----

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)              # [block 2]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_3.R ----

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)              # [block 3]
  list(count_x1_greater_than_one = cnt)
}

# ---- analyze_block_4.R ----

analyze_block_4 <- function(d) {
  cnt <- sum(d$x2 > 0)              # [block 4]
  list(count_x2_greater_than_zero = cnt)
}

# ---- analyze_block_5.R ----

analyze_block_5 <- function(d) {
  cnt <- sum(d$x2 > 1)              # [block 5]
  list(count_x2_greater_than_one = cnt)
}

# ---- analyze_block_6.R ----

analyze_block_6 <- function(d) {
  cnt <- sum(d$y > 0)               # [block 6]
  list(count_y_greater_than_zero = cnt)
}

# ---- analyze_block_7.R ----

analyze_block_7 <- function(d) {
  cnt <- sum(d$y > 1)               # [block 7]
  list(count_y_greater_than_one = cnt)
}

# ---- analyze_block_8.R ----

analyze_block_8 <- function(d) {
  cnt <- sum(d$x1 < 0)              # [block 8]
  list(count_x1_less_than_zero = cnt)
}

# ---- analyze_block_9.R ----

analyze_block_9 <- function(d) {
  cnt <- sum(d$x2 < 0)              # [block 9]
  list(count_x2_less_than_zero = cnt)
}

# ---- analyze_block_10.R ----

analyze_block_10 <- function(d) {
  cnt <- sum(d$y < 0)               # [block 10]
  list(count_y_less_than_zero = cnt)
}

# ---- analyze_block_11.R ----

analyze_block_11 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 11]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_12.R ----

analyze_block_12 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 12]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_13.R ----

analyze_block_13 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 13]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_14.R ----

analyze_block_14 <- function(d) {
  cnt <- sum(d$x1 > 2)              # [block 14]
  list(count_x1_greater_than_two = cnt)
}

# ---- analyze_block_15.R ----

analyze_block_15 <- function(d) {
  cnt <- sum(d$x2 > 2)              # [block 15]
  list(count_x2_greater_than_two = cnt)
}

# ---- analyze_block_16.R ----

analyze_block_16 <- function(d) {
  cnt <- sum(d$y > 2)               # [block 16]
  list(count_y_greater_than_two = cnt)
}

# ---- analyze_block_17.R ----

analyze_block_17 <- function(d) {
  cnt <- sum(d$x1 < -1)             # [block 17]
  list(count_x1_less_than_neg_one = cnt)
}

# ---- analyze_block_18.R ----

analyze_block_18 <- function(d) {
  cnt <- sum(d$x2 < -1)             # [block 18]
  list(count_x2_less_than_neg_one = cnt)
}

# ---- analyze_block_19.R ----

analyze_block_19 <- function(d) {
  cnt <- sum(d$y < -1)              # [block 19]
  list(count_y_less_than_neg_one = cnt)
}

# ---- analyze_block_20.R ----

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)    # [block 20]
  summary(m)
}

# ---- analyze_block_21.R ----

analyze_block_21 <- function(d) {
  cnt <- sum(d$x1 > 1)              # [block 21]
  list(count_x1_greater_than_one = cnt)
}

# ---- analyze_block_22.R ----

analyze_block_22 <- function(d) {
  cnt <- sum(d$x2 > 1)              # [block 22]
  list(count_x2_greater_than_one = cnt)
}

# ---- analyze_block_23.R ----

analyze_block_23 <- function(d) {
  cnt <- sum(d$y > 1)               # [block 23]
  list(count_y_greater_than_one = cnt)
}

# ---- analyze_block_24.R ----

analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 < -1)             # [block 24]
  list(count_x1_less_than_neg_one = cnt)
}

# ---- analyze_block_25.R ----

analyze_block_25 <- function(d) {
  cnt <- sum(d$x2 < -1)             # [block 25]
  list(count_x2_less_than_neg_one = cnt)
}

# ---- analyze_block_26.R ----

analyze_block_26 <- function(d) {
  cnt <- sum(d$y < -1)              # [block 26]
  list(count_y_less_than_neg_one = cnt)
}

# ---- analyze_block_27.R ----

analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 27]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_28.R ----

analyze_block_28 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 28]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_29.R ----

analyze_block_29 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 29]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_30.R ----

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 2)              # [block 30]
  list(count_x1_greater_than_two = cnt)
}

# ---- analyze_block_31.R ----

analyze_block_31 <- function(d) {
  cnt <- sum(d$x2 > 2)              # [block 31]
  list(count_x2_greater_than_two = cnt)
}

# ---- analyze_block_32.R ----

analyze_block_32 <- function(d) {
  cnt <- sum(d$y > 2)               # [block 32]
  list(count_y_greater_than_two = cnt)
}

# ---- analyze_block_33.R ----

analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 < -2)             # [block 33]
  list(count_x1_less_than_neg_two = cnt)
}

# ---- analyze_block_34.R ----

analyze_block_34 <- function(d) {
  cnt <- sum(d$x2 < -2)             # [block 34]
  list(count_x2_less_than_neg_two = cnt)
}

# ---- analyze_block_35.R ----

analyze_block_35 <- function(d) {
  cnt <- sum(d$y < -2)              # [block 35]
  list(count_y_less_than_neg_two = cnt)
}

# ---- analyze_block_36.R ----

analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 36]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_37.R ----

analyze_block_37 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 37]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_38.R ----

analyze_block_38 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 38]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_39.R ----

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)              # [block 39]
  list(count_x1_greater_than_one = cnt)
}

# ---- analyze_block_40.R ----

analyze_block_40 <- function(d) {
  cnt <- sum(d$x2 > 1)              # [block 40]
  list(count_x2_greater_than_one = cnt)
}

# ---- analyze_block_41.R ----

analyze_block_41 <- function(d) {
  cnt <- sum(d$y > 1)               # [block 41]
  list(count_y_greater_than_one = cnt)
}

# ---- analyze_block_42.R ----

analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 < -1)             # [block 42]
  list(count_x1_less_than_neg_one = cnt)
}

# ---- analyze_block_43.R ----

analyze_block_43 <- function(d) {
  cnt <- sum(d$x2 < -1)             # [block 43]
  list(count_x2_less_than_neg_one = cnt)
}

# ---- analyze_block_44.R ----

analyze_block_44 <- function(d) {
  cnt <- sum(d$y < -1)              # [block 44]
  list(count_y_less_than_neg_one = cnt)
}

# ---- analyze_block_45.R ----

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 45]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_46.R ----

analyze_block_46 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 46]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_47.R ----

analyze_block_47 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 47]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_48.R ----

analyze_block_48 <- function(d) {
  cnt <- sum(d$x1 > 2)              # [block 48]
  list(count_x1_greater_than_two = cnt)
}

# ---- analyze_block_49.R ----

analyze_block_49 <- function(d) {
  cnt <- sum(d$x2 > 2)              # [block 49]
  list(count_x2_greater_than_two = cnt)
}

# ---- analyze_block_50.R ----

analyze_block_50 <- function(d) {
  cnt <- sum(d$y > 2)               # [block 50]
  list(count_y_greater_than_two = cnt)
}

# ---- analyze_block_51.R ----

analyze_block_51 <- function(d) {
  cnt <- sum(d$x1 < -2)             # [block 51]
  list(count_x1_less_than_neg_two = cnt)
}

# ---- analyze_block_52.R ----

analyze_block_52 <- function(d) {
  cnt <- sum(d$x2 < -2)             # [block 52]
  list(count_x2_less_than_neg_two = cnt)
}

# ---- analyze_block_53.R ----

analyze_block_53 <- function(d) {
  cnt <- sum(d$y < -2)              # [block 53]
  list(count_y_less_than_neg_two = cnt)
}

# ---- analyze_block_54.R ----

analyze_block_54 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 54]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_55.R ----

analyze_block_55 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 55]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_56.R ----

analyze_block_56 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 56]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_57.R ----

analyze_block_57 <- function(d) {
  cnt <- sum(d$x1 > 3)              # [block 57]
  list(count_x1_greater_than_three = cnt)
}

# ---- analyze_block_58.R ----

analyze_block_58 <- function(d) {
  cnt <- sum(d$x2 > 3)              # [block 58]
  list(count_x2_greater_than_three = cnt)
}

# ---- analyze_block_59.R ----

analyze_block_59 <- function(d) {
  cnt <- sum(d$y > 3)               # [block 59]
  list(count_y_greater_than_three = cnt)
}

# ---- analyze_block_60.R ----

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 < -2)             # [block 60]
  list(count_x1_less_than_neg_two = cnt)
}

# ---- analyze_block_61.R ----

analyze_block_61 <- function(d) {
  cnt <- sum(d$x2 < -2)             # [block 61]
  list(count_x2_less_than_neg_two = cnt)
}

# ---- analyze_block_62.R ----

analyze_block_62 <- function(d) {
  cnt <- sum(d$y < -2)              # [block 62]
  list(count_y_less_than_neg_two = cnt)
}

# ---- analyze_block_63.R ----

analyze_block_63 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 63]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_64.R ----

analyze_block_64 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 64]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_65.R ----

analyze_block_65 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 65]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_66.R ----

analyze_block_66 <- function(d) {
  cnt <- sum(d$x1 > 3)              # [block 66]
  list(count_x1_greater_than_three = cnt)
}

# ---- analyze_block_67.R ----

analyze_block_67 <- function(d) {
  cnt <- sum(d$x2 > 3)              # [block 67]
  list(count_x2_greater_than_three = cnt)
}

# ---- analyze_block_68.R ----

analyze_block_68 <- function(d) {
  cnt <- sum(d$y > 3)               # [block 68]
  list(count_y_greater_than_three = cnt)
}

# ---- analyze_block_69.R ----

analyze_block_69 <- function(d) {
  cnt <- sum(d$x1 < -2)             # [block 69]
  list(count_x1_less_than_neg_two = cnt)
}

# ---- analyze_block_70.R ----

analyze_block_70 <- function(d) {
  cnt <- sum(d$x2 < -2)             # [block 70]
  list(count_x2_less_than_neg_two = cnt)
}

# ---- analyze_block_71.R ----

analyze_block_71 <- function(d) {
  cnt <- sum(d$y < -2)              # [block 71]
  list(count_y_less_than_neg_two = cnt)
}

# ---- analyze_block_72.R ----

analyze_block_72 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 72]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_73.R ----

analyze_block_73 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 73]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_74.R ----

analyze_block_74 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 74]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_75.R ----

analyze_block_75 <- function(d) {
  cnt <- sum(d$x1 > 3)              # [block 75]
  list(count_x1_greater_than_three = cnt)
}

# ---- analyze_block_76.R ----

analyze_block_76 <- function(d) {
  cnt <- sum(d$x2 > 3)              # [block 76]
  list(count_x2_greater_than_three = cnt)
}

# ---- analyze_block_77.R ----

analyze_block_77 <- function(d) {
  cnt <- sum(d$y > 3)               # [block 77]
  list(count_y_greater_than_three = cnt)
}

# ---- analyze_block_78.R ----

analyze_block_78 <- function(d) {
  cnt <- sum(d$x1 < -2)             # [block 78]
  list(count_x1_less_than_neg_two = cnt)
}

# ---- analyze_block_79.R ----

analyze_block_79 <- function(d) {
  cnt <- sum(d$x2 < -2)             # [block 79]
  list(count_x2_less_than_neg_two = cnt)
}

# ---- analyze_block_80.R ----

analyze_block_80 <- function(d) {
  cnt <- sum(d$y < -2)              # [block 80]
  list(count_y_less_than_neg_two = cnt)
}

# ---- analyze_block_81.R ----

analyze_block_81 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 81]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_82.R ----

analyze_block_82 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 82]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_83.R ----

analyze_block_83 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 83]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_84.R ----

analyze_block_84 <- function(d) {
  cnt <- sum(d$x1 > 3)              # [block 84]
  list(count_x1_greater_than_three = cnt)
}

# ---- analyze_block_85.R ----

analyze_block_85 <- function(d) {
  cnt <- sum(d$x2 > 3)              # [block 85]
  list(count_x2_greater_than_three = cnt)
}

# ---- analyze_block_86.R ----

analyze_block_86 <- function(d) {
  cnt <- sum(d$y > 3)               # [block 86]
  list(count_y_greater_than_three = cnt)
}

# ---- analyze_block_87.R ----

analyze_block_87 <- function(d) {
  cnt <- sum(d$x1 < -2)             # [block 87]
  list(count_x1_less_than_neg_two = cnt)
}

# ---- analyze_block_88.R ----

analyze_block_88 <- function(d) {
  cnt <- sum(d$x2 < -2)             # [block 88]
  list(count_x2_less_than_neg_two = cnt)
}

# ---- analyze_block_89.R ----

analyze_block_89 <- function(d) {
  cnt <- sum(d$y < -2)              # [block 89]
  list(count_y_less_than_neg_two = cnt)
}

# ---- analyze_block_90.R ----

analyze_block_90 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 90]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_91.R ----

analyze_block_91 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 91]
  list(count_x2_equal_to_zero = cnt)
}

# ---- analyze_block_92.R ----

analyze_block_92 <- function(d) {
  cnt <- sum(d$y == 0)              # [block 92]
  list(count_y_equal_to_zero = cnt)
}

# ---- analyze_block_93.R ----

analyze_block_93 <- function(d) {
  cnt <- sum(d$x1 > 3)              # [block 93]
  list(count_x1_greater_than_three = cnt)
}

# ---- analyze_block_94.R ----

analyze_block_94 <- function(d) {
  cnt <- sum(d$x2 > 3)              # [block 94]
  list(count_x2_greater_than_three = cnt)
}

# ---- analyze_block_95.R ----

analyze_block_95 <- function(d) {
  cnt <- sum(d$y > 3)               # [block 95]
  list(count_y_greater_than_three = cnt)
}

# ---- analyze_block_96.R ----

analyze_block_96 <- function(d) {
  cnt <- sum(d$x1 < -2)             # [block 96]
  list(count_x1_less_than_neg_two = cnt)
}

# ---- analyze_block_97.R ----

analyze_block_97 <- function(d) {
  cnt <- sum(d$x2 < -2)             # [block 97]
  list(count_x2_less_than_neg_two = cnt)
}

# ---- analyze_block_98.R ----

analyze_block_98 <- function(d) {
  cnt <- sum(d$y < -2)              # [block 98]
  list(count_y_less_than_neg_two = cnt)
}

# ---- analyze_block_99.R ----

analyze_block_99 <- function(d) {
  cnt <- sum(d$x1 == 0)             # [block 99]
  list(count_x1_equal_to_zero = cnt)
}

# ---- analyze_block_100.R ----

analyze_block_100 <- function(d) {
  cnt <- sum(d$x2 == 0)             # [block 100]
  list(count_x2_equal_to_zero = cnt)
}
