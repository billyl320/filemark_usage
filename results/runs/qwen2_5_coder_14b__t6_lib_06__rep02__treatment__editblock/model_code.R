# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n, min = 0, max = 1)
  x3 <- sample(c(NA, rnorm(n)), size = n, replace = TRUE)
  g <- factor(sample(LETTERS[1:4], size = n, replace = TRUE))
  y <- 2 * x1 + 3 * x2 + 0.5 * x3 + rnorm(n)
  data.frame(x1, x2, x3, g, y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # [block 1]
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  # [block 2]
  list(mean_x2 = mean(d$x2), median_x2 = median(d$x2))
}

analyze_block_3 <- function(d) {
  # [block 3]
  list(range_x1 = range(d$x1))
}

analyze_block_4 <- function(d) {
  # [block 4]
  list(var_x2 = var(d$x2))
}

analyze_block_5 <- function(d) {
  # [block 5]
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_6 <- function(d) {
  # [block 6]
  list(sum_g_A = sum(d$g == "A"))
}

analyze_block_7 <- function(d) {
  # [block 7]
  list(mean_y_given_g_B = mean(d$y[d$g == "B"], na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  # [block 8]
  list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_9 <- function(d) {
  # [block 9]
  list(summary_x3 = summary(d$x3))
}

analyze_block_10 <- function(d) {
  # [block 10]
  list(mean_x1_given_g_C = mean(d$x1[d$g == "C"], na.rm = TRUE))
}

analyze_block_11 <- function(d) {
  # [block 11]
  list(sd_y_given_g_D = sd(d$y[d$g == "D"], na.rm = TRUE))
}

analyze_block_12 <- function(d) {
  # [block 12]
  list(mean_x2_given_x1_positive = mean(d$x2[d$x1 > 0], na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  # [block 13]
  list(sd_x1_given_g_A = sd(d$x1[d$g == "A"], na.rm = TRUE))
}

analyze_block_14 <- function(d) {
  # [block 14]
  list(mean_y_given_x2_greater_than_0.5 = mean(d$y[d$x2 > 0.5], na.rm = TRUE))
}

analyze_block_15 <- function(d) {
  # [block 15]
  list(cor_x1_y = cor(d$x1, d$y))
}

analyze_block_16 <- function(d) {
  # [block 16]
  list(mean_x3_given_g_B = mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_17 <- function(d) {
  # [block 17]
  list(sd_y_given_x1_greater_than_0 = sd(d$y[d$x1 > 0], na.rm = TRUE))
}

analyze_block_18 <- function(d) {
  # [block 18]
  list(mean_x2_given_g_C = mean(d$x2[d$g == "C"], na.rm = TRUE))
}

analyze_block_19 <- function(d) {
  # [block 19]
  list(sd_x3_given_y_greater_than_0 = sd(d$x3[d$y > 0], na.rm = TRUE))
}

analyze_block_20 <- function(d) {
  # [block 20]
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_21 <- function(d) {
  # [block 21]
  list(mean_x3_given_g_D = mean(d$x3[d$g == "D"], na.rm = TRUE))
}

analyze_block_22 <- function(d) {
  # [block 22]
  list(sd_y_given_g_A = sd(d$y[d$g == "A"], na.rm = TRUE))
}

analyze_block_23 <- function(d) {
  # [block 23]
  list(mean_x1_given_x2_greater_than_0.5 = mean(d$x1[d$x2 > 0.5], na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  # [block 24]
  list(sd_x2_given_g_B = sd(d$x2[d$g == "B"], na.rm = TRUE))
}

analyze_block_25 <- function(d) {
  # [block 25]
  list(mean_y_given_x3_greater_than_0 = mean(d$y[d$x3 > 0], na.rm = TRUE))
}

analyze_block_26 <- function(d) {
  # [block 26]
  list(sd_x1_given_g_C = sd(d$x1[d$g == "C"], na.rm = TRUE))
}

analyze_block_27 <- function(d) {
  # [block 27]
  list(mean_x3_given_y_greater_than_0.5 = mean(d$x3[d$y > 0.5], na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  # [block 28]
  list(sd_y_given_g_D = sd(d$y[d$g == "D"], na.rm = TRUE))
}

analyze_block_29 <- function(d) {
  # [block 29]
  list(mean_x1_given_x3_greater_than_0 = mean(d$x1[d$x3 > 0], na.rm = TRUE))
}

analyze_block_30 <- function(d) {
  # [block 30]
  list(sd_x2_given_g_A = sd(d$x2[d$g == "A"], na.rm = TRUE))
}

analyze_block_31 <- function(d) {
  # [block 31]
  list(mean_y_given_x1_greater_than_0.5 = mean(d$y[d$x1 > 0.5], na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  # [block 32]
  list(sd_x3_given_g_B = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  # [block 33]
  list(mean_x1_given_y_greater_than_0 = mean(d$x1[d$y > 0], na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  # [block 34]
  list(sd_y_given_g_C = sd(d$y[d$g == "C"], na.rm = TRUE))
}

analyze_block_35 <- function(d) {
  # [block 35]
  list(mean_x2_given_x1_greater_than_0.5 = mean(d$x2[d$x1 > 0.5], na.rm = TRUE))
}

analyze_block_36 <- function(d) {
  # [block 36]
  list(sd_x3_given_g_D = sd(d$x3[d$g == "D"], na.rm = TRUE))
}

analyze_block_37 <- function(d) {
  # [block 37]
  mu <- mean(d$x3, na.rm = TRUE)
  list(mean_x3 = mu)
}

analyze_block_38 <- function(d) {
  # [block 38]
  list(sd_y_given_g_A = sd(d$y[d$g == "A"], na.rm = TRUE))
}

analyze_block_39 <- function(d) {
  # [block 39]
  list(mean_x1_given_x2_greater_than_0.5 = mean(d$x1[d$x2 > 0.5], na.rm = TRUE))
}

analyze_block_40 <- function(d) {
  # [block 40]
  list(sd_x2_given_g_B = sd(d$x2[d$g == "B"], na.rm = TRUE))
}

analyze_block_41 <- function(d) {
  # [block 41]
  list(mean_y_given_x3_greater_than_0 = mean(d$y[d$x3 > 0], na.rm = TRUE))
}

analyze_block_42 <- function(d) {
  # [block 42]
  list(sd_x1_given_g_C = sd(d$x1[d$g == "C"], na.rm = TRUE))
}

analyze_block_43 <- function(d) {
  # [block 43]
  list(mean_x3_given_y_greater_than_0.5 = mean(d$x3[d$y > 0.5], na.rm = TRUE))
}

analyze_block_44 <- function(d) {
  # [block 44]
  list(sd_y_given_g_D = sd(d$y[d$g == "D"], na.rm = TRUE))
}

analyze_block_45 <- function(d) {
  # [block 45]
  list(mean_x1_given_x3_greater_than_0 = mean(d$x1[d$x3 > 0], na.rm = TRUE))
}

analyze_block_46 <- function(d) {
  # [block 46]
  list(sd_x2_given_g_A = sd(d$x2[d$g == "A"], na.rm = TRUE))
}

analyze_block_47 <- function(d) {
  # [block 47]
  list(mean_y_given_x1_greater_than_0.5 = mean(d$y[d$x1 > 0.5], na.rm = TRUE))
}

analyze_block_48 <- function(d) {
  # [block 48]
  list(sd_x3_given_g_B = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_49 <- function(d) {
  # [block 49]
  list(mean_x1_given_y_greater_than_0 = mean(d$x1[d$y > 0], na.rm = TRUE))
}

analyze_block_50 <- function(d) {
  # [block 50]
  list(sd_y_given_g_C = sd(d$y[d$g == "C"], na.rm = TRUE))
}

# ---- driver code ----
set.seed(123)
d <- make_data()

res_list <- vector("list", length = 50)

for (i in seq_along(res_list)) {
  res_list[[i]] <- do.call(paste0("analyze_block_", i), list(d))
}

names(res_list) <- paste0("block_", seq_along(res_list))

print(res_list)
