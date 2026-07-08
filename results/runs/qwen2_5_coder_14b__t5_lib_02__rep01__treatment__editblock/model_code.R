# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 3 * x1 + 2 * x2 + rnorm(n, mean = 0, sd = 5)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), median_x2 = median(d$x2))
}

analyze_block_3 <- function(d) {
  list(count_gA = sum(d$g == "A"), count_gB = sum(d$g == "B"))
}

analyze_block_4 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_5 <- function(d) {
  list(range_y = range(d$y))
}

analyze_block_6 <- function(d) {
  list(mean_x2_by_gA = mean(d$x2[d$g == "A"]), mean_x2_by_gB = mean(d$x2[d$g == "B"]))
}

analyze_block_7 <- function(d) {
  list(sd_y_by_gA = sd(d$y[d$g == "A"]), sd_y_by_gB = sd(d$y[d$g == "B"]))
}

analyze_block_8 <- function(d) {
  list(median_x1 = median(d$x1))
}

analyze_block_9 <- function(d) {
  list(range_x2 = range(d$x2))
}

analyze_block_10 <- function(d) {
  list(mean_y_by_gA = mean(d$y[d$g == "A"]), mean_y_by_gB = mean(d$y[d$g == "B"]))
}

analyze_block_11 <- function(d) {
  list(sd_x1_by_gA = sd(d$x1[d$g == "A"]), sd_x1_by_gB = sd(d$x1[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  list(median_y = median(d$y))
}

analyze_block_13 <- function(d) {
  list(range_x1 = range(d$x1))
}

analyze_block_14 <- function(d) {
  list(mean_x1_by_gA = mean(d$x1[d$g == "A"]), mean_x1_by_gB = mean(d$x1[d$g == "B"]))
}

analyze_block_15 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_16 <- function(d) {
  list(median_x2 = median(d$x2))
}

analyze_block_17 <- function(d) {
  list(mean_y_by_gA = mean(d$y[d$g == "A"]), mean_y_by_gB = mean(d$y[d$g == "B"]))
}

analyze_block_18 <- function(d) {
  list(sd_x2_by_gA = sd(d$x2[d$g == "A"]), sd_x2_by_gB = sd(d$x2[d$g == "B"]))
}

analyze_block_19 <- function(d) {
  list(median_y_by_gA = median(d$y[d$g == "A"]), median_y_by_gB = median(d$y[d$g == "B"]))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_21 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_22 <- function(d) {
  list(mean_x3_by_gA = mean(d$x3[d$g == "A"], na.rm = TRUE), mean_x3_by_gB = mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_23 <- function(d) {
  list(sd_x3_by_gA = sd(d$x3[d$g == "A"], na.rm = TRUE), sd_x3_by_gB = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_26 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_27 <- function(d) {
  list(mean_x3_by_gA = mean(d$x3[d$g == "A"], na.rm = TRUE), mean_x3_by_gB = mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  list(sd_x3_by_gA = sd(d$x3[d$g == "A"], na.rm = TRUE), sd_x3_by_gB = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_29 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_31 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  list(mean_x3_by_gA = mean(d$x3[d$g == "A"], na.rm = TRUE), mean_x3_by_gB = mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  list(sd_x3_by_gA = sd(d$x3[d$g == "A"], na.rm = TRUE), sd_x3_by_gB = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_36 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_37 <- function(d) {
  list(mean_x3_by_gA = mean(d$x3[d$g == "A"], na.rm = TRUE), mean_x3_by_gB = mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_38 <- function(d) {
  list(sd_x3_by_gA = sd(d$x3[d$g == "A"], na.rm = TRUE), sd_x3_by_gB = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_39 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_41 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_42 <- function(d) {
  list(mean_x3_by_gA = mean(d$x3[d$g == "A"], na.rm = TRUE), mean_x3_by_gB = mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_43 <- function(d) {
  list(sd_x3_by_gA = sd(d$x3[d$g == "A"], na.rm = TRUE), sd_x3_by_gB = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_44 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_46 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_47 <- function(d) {
  list(mean_y_by_gA = mean(d$y[d$g == "A"]), mean_y_by_gB = mean(d$y[d$g == "B"]))
}

analyze_block_48 <- function(d) {
  list(sd_x3_by_gA = sd(d$x3[d$g == "A"], na.rm = TRUE), sd_x3_by_gB = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_49 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

# ---- driver code ----
d <- make_data()

res_list <- list(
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
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d),
  analyze_block_49(d),
  analyze_block_50(d)
)

# Print results for verification
lapply(res_list, print)
