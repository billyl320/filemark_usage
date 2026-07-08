# ---- data generation ----

make_data <- function() {
  set.seed(42)
  n <- 1000
  
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rbinom(n, size = 1, prob = 0.6)
  y <- 3 + 0.5 * x1 - 2 * x2 + rnorm(n, mean = 0, sd = 5)
  
  g <- sample(c("A", "B"), n, replace = TRUE)
  
  x3 <- rnorm(n, mean = 50, sd = 10)
  x3[sample(1:n, size = floor(0.2 * n))] <- NA
  
  data.frame(x1 = x1, x2 = x2, y = y, g = g, x3 = x3)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # [block 1]
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  # [block 2]
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_3 <- function(d) {
  # [block 3]
  list(prop_gA = sum(d$g == "A") / nrow(d))
}

analyze_block_4 <- function(d) {
  # [block 4]
  list(mean_x2_given_gA = mean(d$x2[d$g == "A"]), mean_x2_given_gB = mean(d$x2[d$g == "B"]))
}

analyze_block_5 <- function(d) {
  # [block 5]
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_6 <- function(d) {
  # [block 6]
  list(mean_y_given_x2_0 = mean(d$y[d$x2 == 0]), mean_y_given_x2_1 = mean(d$y[d$x2 == 1]))
}

analyze_block_7 <- function(d) {
  # [block 7]
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  # [block 8]
  list(prop_na_x3 = sum(is.na(d$x3)) / nrow(d))
}

analyze_block_9 <- function(d) {
  # [block 9]
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_10 <- function(d) {
  # [block 10]
  list(mean_x1_given_gA = mean(d$x1[d$g == "A"]), mean_x1_given_gB = mean(d$x1[d$g == "B"]))
}

analyze_block_11 <- function(d) {
  # [block 11]
  list(prop_x2_0 = sum(d$x2 == 0) / nrow(d), prop_x2_1 = sum(d$x2 == 1) / nrow(d))
}

analyze_block_12 <- function(d) {
  # [block 12]
  list(mean_y_given_gA_x2_0 = mean(d$y[d$g == "A" & d$x2 == 0]), mean_y_given_gB_x2_1 = mean(d$y[d$g == "B" & d$x2 == 1]))
}

analyze_block_13 <- function(d) {
  # [block 13]
  list(mean_x3_given_gA = mean(d$x3[d$g == "A"], na.rm = TRUE), mean_x3_given_gB = mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_14 <- function(d) {
  # [block 14]
  list(mean_y_given_x2_0 = mean(d$y[d$x2 == 0]), mean_y_given_x2_1 = mean(d$y[d$x2 == 1]))
}

analyze_block_15 <- function(d) {
  # [block 15]
  list(mean_x1_given_gA_x2_0 = mean(d$x1[d$g == "A" & d$x2 == 0]), mean_x1_given_gB_x2_1 = mean(d$x1[d$g == "B" & d$x2 == 1]))
}

analyze_block_16 <- function(d) {
  # [block 16]
  list(mean_y_given_gA_x3_na = mean(d$y[d$g == "A" & is.na(d$x3)]), mean_y_given_gB_x3_notna = mean(d$y[d$g == "B" & !is.na(d$x3)]))
}

analyze_block_17 <- function(d) {
  # [block 17]
  list(mean_x3_given_gA_x2_0 = mean(d$x3[d$g == "A" & d$x2 == 0], na.rm = TRUE), mean_x3_given_gB_x2_1 = mean(d$x3[d$g == "B" & d$x2 == 1], na.rm = TRUE))
}

analyze_block_18 <- function(d) {
  # [block 18]
  list(mean_y_given_x2_0 = mean(d$y[d$x2 == 0]), mean_y_given_x2_1 = mean(d$y[d$x2 == 1]))
}

analyze_block_19 <- function(d) {
  # [block 19]
  list(mean_x1_given_gA_x3_na = mean(d$x1[d$g == "A" & is.na(d$x3)]), mean_x1_given_gB_x3_notna = mean(d$x1[d$g == "B" & !is.na(d$x3)]))
}

analyze_block_20 <- function(d) {
  # [block 20]
  list(mean_y_given_gA_x3_na = mean(d$y[d$g == "A" & is.na(d$x3)]), mean_y_given_gB_x3_notna = mean(d$y[d$g == "B" & !is.na(d$x3)]))
}

analyze_block_21 <- function(d) {
  # [block 21]
  list(mean_x1_given_gA_x2_0 = mean(d$x1[d$g == "A" & d$x2 == 0]), mean_x1_given_gB_x2_1 = mean(d$x1[d$g == "B" & d$x2 == 1]))
}

analyze_block_22 <- function(d) {
  # [block 22]
  list(mean_y_given_x2_0 = mean(d$y[d$x2 == 0]), mean_y_given_x2_1 = mean(d$y[d$x2 == 1]))
}

analyze_block_23 <- function(d) {
  # [block 23]
  list(mean_x3_given_gA_x2_0 = mean(d$x3[d$g == "A" & d$x2 == 0], na.rm = TRUE), mean_x3_given_gB_x2_1 = mean(d$x3[d$g == "B" & d$x2 == 1], na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  # [block 24]
  list(mean_y_given_gA_x3_na = mean(d$y[d$g == "A" & is.na(d$x3)]), mean_y_given_gB_x3_notna = mean(d$y[d$g == "B" & !is.na(d$x3)]))
}

analyze_block_25 <- function(d) {
  # [block 25]
  list(mean_x1_given_gA_x3_na = mean(d$x1[d$g == "A" & is.na(d$x3)]), mean_x1_given_gB_x3_notna = mean(d$x1[d$g == "B" & !is.na(d$x3)]))
}

analyze_block_26 <- function(d) {
  # [block 26]
  list(mean_y_given_gA_x3_na = mean(d$y[d$g == "A" & is.na(d$x3)]), mean_y_given_gB_x3_notna = mean(d$y[d$g == "B" & !is.na(d$x3)]))
}

analyze_block_27 <- function(d) {
  # [block 27]
  list(mean_x1_given_gA_x2_0 = mean(d$x1[d$g == "A" & d$x2 == 0]), mean_x1_given_gB_x2_1 = mean(d$x1[d$g == "B" & d$x2 == 1]))
}

analyze_block_28 <- function(d) {
  # [block 28]
  list(mean_y_given_x2_0 = mean(d$y[d$x2 == 0]), mean_y_given_x2_1 = mean(d$y[d$x2 == 1]))
}

analyze_block_29 <- function(d) {
  # [block 29]
  list(mean_x3_given_gA_x2_0 = mean(d$x3[d$g == "A" & d$x2 == 0], na.rm = TRUE), mean_x3_given_gB_x2_1 = mean(d$x3[d$g == "B" & d$x2 == 1], na.rm = TRUE))
}

analyze_block_30 <- function(d) {
  # [block 30]
  list(mean_y_given_gA_x3_na = mean(d$y[d$g == "A" & is.na(d$x3)]), mean_y_given_gB_x3_notna = mean(d$y[d$g == "B" & !is.na(d$x3)]))
}

# ---- driver code ----

d <- make_data()

results <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d)
)

# Print results for verification
for (i in seq_along(results)) {
  cat("Block", i, ":\n")
  print(results[[i]])
  cat("\n")
}
