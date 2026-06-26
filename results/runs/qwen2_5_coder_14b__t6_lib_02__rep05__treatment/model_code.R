# ---- make_data ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 1]
  summary(m)
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 2]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 3]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 4]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 5]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_6 ----
analyze_block_6 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 6]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_7 ----
analyze_block_7 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 7]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_8 ----
analyze_block_8 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 8]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_9 ----
analyze_block_9 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 9]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_10 ----
analyze_block_10 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 10]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_11 ----
analyze_block_11 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 11]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_12 ----
analyze_block_12 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 12]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_13 ----
analyze_block_13 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 13]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_14 ----
analyze_block_14 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 14]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 15]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_16 ----
analyze_block_16 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 16]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_17 ----
analyze_block_17 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 17]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 18]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_19 ----
analyze_block_19 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 19]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_20 ----
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 20]
  summary(m)
}

# ---- analyze_block_21 ----
analyze_block_21 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 21]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_22 ----
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 22]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_23 ----
analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 23]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_24 ----
analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 24]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_25 ----
analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 25]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_26 ----
analyze_block_26 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 26]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_27 ----
analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 27]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_28 ----
analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 28]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_29 ----
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 29]
  list(count_x1_greater_than_one = cnt)
}

# ---- analyze_block_30 ----
analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 30]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_31 ----
analyze_block_31 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 31]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_32 ----
analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 32]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_33 ----
analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 33]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_34 ----
analyze_block_34 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 34]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_35 ----
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 35]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_36 ----
analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 36]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_37 ----
analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 37]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_38 ----
analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 38]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_39 ----
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 39]
  list(count_x1_greater_than_one = cnt)
}

# ---- analyze_block_40 ----
analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 40]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_41 ----
analyze_block_41 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 41]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_42 ----
analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 42]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_43 ----
analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 43]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_44 ----
analyze_block_44 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 44]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_45 ----
analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 45]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_46 ----
analyze_block_46 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 46]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_47 ----
analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 47]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_48 ----
analyze_block_48 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 48]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_49 ----
analyze_block_49 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 49]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_50 ----
analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 50]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_51 ----
analyze_block_51 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 51]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_52 ----
analyze_block_52 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 52]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_53 ----
analyze_block_53 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 53]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_54 ----
analyze_block_54 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 54]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_55 ----
analyze_block_55 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 55]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_56 ----
analyze_block_56 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 56]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_57 ----
analyze_block_57 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 57]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_58 ----
analyze_block_58 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 58]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_59 ----
analyze_block_59 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 59]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_60 ----
analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 60]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_61 ----
analyze_block_61 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 61]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_62 ----
analyze_block_62 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 62]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_63 ----
analyze_block_63 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 63]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_64 ----
analyze_block_64 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 64]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_65 ----
analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 65]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_66 ----
analyze_block_66 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 66]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_67 ----
analyze_block_67 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 67]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_68 ----
analyze_block_68 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 68]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_69 ----
analyze_block_69 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 69]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_70 ----
analyze_block_70 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 70]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_71 ----
analyze_block_71 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 71]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_72 ----
analyze_block_72 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 72]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_73 ----
analyze_block_73 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 73]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_74 ----
analyze_block_74 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 74]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_75 ----
analyze_block_75 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 75]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_76 ----
analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 76]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_77 ----
analyze_block_77 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 77]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_78 ----
analyze_block_78 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 78]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_79 ----
analyze_block_79 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 79]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_80 ----
analyze_block_80 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 80]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_81 ----
analyze_block_81 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 81]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_82 ----
analyze_block_82 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 82]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_83 ----
analyze_block_83 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 83]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_84 ----
analyze_block_84 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 84]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_85 ----
analyze_block_85 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 85]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_86 ----
analyze_block_86 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 86]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_87 ----
analyze_block_87 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 87]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_88 ----
analyze_block_88 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 88]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_89 ----
analyze_block_89 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 89]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_90 ----
analyze_block_90 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 90]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_91 ----
analyze_block_91 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 91]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_92 ----
analyze_block_92 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 92]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_93 ----
analyze_block_93 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 93]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_94 ----
analyze_block_94 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 94]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_95 ----
analyze_block_95 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 95]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_96 ----
analyze_block_96 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 96]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_97 ----
analyze_block_97 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 97]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_98 ----
analyze_block_98 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 98]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_99 ----
analyze_block_99 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 99]
  list(count_x1_greater_than_zero = cnt)
}

# ---- analyze_block_100 ----
analyze_block_100 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 100]
  list(count_x1_greater_than_zero = cnt)
}
