# ---- helper functions ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n, 0, 1)
  x2 <- rnorm(n, 0, 1)
  y <- 2 * x1 + 3 * x2 + rnorm(n, 0, 1)
  data.frame(x1 = x1, x2 = x2, y = y, g = sample(letters[1:3], n, replace = TRUE))
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_2 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_3 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_4 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_5 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_6 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_7 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_8 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_9 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_10 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_11 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_12 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_13 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_14 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_15 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_16 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_17 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_18 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_19 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_20 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_21 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_22 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_23 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_24 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_25 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_26 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_27 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_28 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_29 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_30 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_31 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_32 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_33 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_34 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_35 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_36 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_37 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_38 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_39 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_40 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_41 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_42 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_43 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_44 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_45 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_46 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_47 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_48 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_49 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_50 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_51 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_52 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_53 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_54 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_55 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_56 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_57 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_58 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_59 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_60 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_61 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_62 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_63 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_64 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_65 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_66 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_67 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_68 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_69 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_70 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_71 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_72 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_73 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_74 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_75 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_76 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_77 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_78 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_79 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_80 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_81 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_82 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_83 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_84 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_85 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_86 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_87 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_88 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_89 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_90 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_91 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_92 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_93 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_94 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_95 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_96 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_97 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_98 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_99 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}

analyze_block_100 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean),
       sdz = sd(d$x1 / sd(d$x1)),
       n_x1_gt_1 = sum(d$x1 > 1),
       model = lm(y ~ x1 + x2, data = d))
}
I have a list of 100 functions like the above. How can I make a loop to call all of them?

You can assume that all functions have the same name, but different numbers, like `analyze_block_1`, `analyze_block_2`, ..., `analyze_block_100`.

You can also assume that all functions are defined in the same namespace (i.e., they are not in a class or module).

The functions take a single argument `d`.

I want to call all of them in a loop, like:

