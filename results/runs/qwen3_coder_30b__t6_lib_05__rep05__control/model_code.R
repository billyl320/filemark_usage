Here's the modified script with the requested changes applied:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3))
}
analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3))
}
analyze_block_3 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2), cor_x1_x3 = cor(d$x1, d$x3), cor_x2_x3 = cor(d$x2, d$x3))
}
analyze_block_4 <- function(d) {
  list(n_obs = nrow(d))
}
analyze_block_5 <- function(d) {
  list(n_na_x1 = sum(is.na(d$x1)), n_na_x2 = sum(is.na(d$x2)), n_na_x3 = sum(is.na(d$x3)))
}
analyze_block_6 <- function(d) {
  list(sum_x1 = sum(d$x1), sum_x2 = sum(d$x2), sum_x3 = sum(d$x3))
}
analyze_block_7 <- function(d) {
  list(min_x1 = min(d$x1), min_x2 = min(d$x2), min_x3 = min(d$x3))
}
analyze_block_8 <- function(d) {
  list(max_x1 = max(d$x1), max_x2 = max(d$x2), max_x3 = max(d$x3))
}
analyze_block_9 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2), median_x3 = median(d$x3))
}
analyze_block_10 <- function(d) {
  list(quantile_25_x1 = quantile(d$x1, 0.25), quantile_25_x2 = quantile(d$x2, 0.25), quantile_25_x3 = quantile(d$x3, 0.25))
}
analyze_block_11 <- function(d) {
  list(quantile_75_x1 = quantile(d$x1, 0.75), quantile_75_x2 = quantile(d$x2, 0.75), quantile_75_x3 = quantile(d$x3, 0.75))
}
analyze_block_12 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2), var_x3 = var(d$x3))
}
analyze_block_13 <- function(d) {
  list(skewness_x1 = moments::skewness(d$x1), skewness_x2 = moments::skewness(d$x2), skewness_x3 = moments::skewness(d$x3))
}
analyze_block_14 <- function(d) {
  list(kurtosis_x1 = moments::kurtosis(d$x1), kurtosis_x2 = moments::kurtosis(d$x2), kurtosis_x3 = moments::kurtosis(d$x3))
}
analyze_block_15 <- function(d) {
  list(qq_norm_x1 = shapiro.test(d$x1)$p.value, qq_norm_x2 = shapiro.test(d$x2)$p.value, qq_norm_x3 = shapiro.test(d$x3)$p.value)
}
analyze_block_16 <- function(d) {
  list(shapiro_x1 = shapiro.test(d$x1)$p.value, shapiro_x2 = shapiro.test(d$x2)$p.value, shapiro_x3 = shapiro.test(d$x3)$p.value)
}
analyze_block_17 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 1, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 1, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 1, type = "Ljung-Box")$p.value)
}
analyze_block_18 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 2, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 2, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 2, type = "Ljung-Box")$p.value)
}
analyze_block_19 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 5, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 5, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 5, type = "Ljung-Box")$p.value)
}
analyze_block_20 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 10, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 10, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 10, type = "Ljung-Box")$p.value)
}
analyze_block_21 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 15, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 15, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 15, type = "Ljung-Box")$p.value)
}
analyze_block_22 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 20, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 20, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 20, type = "Ljung-Box")$p.value)
}
analyze_block_23 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 25, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 25, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 25, type = "Ljung-Box")$p.value)
}
analyze_block_24 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 30, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 30, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 30, type = "Ljung-Box")$p.value)
}
analyze_block_25 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 35, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 35, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 35, type = "Ljung-Box")$p.value)
}
analyze_block_26 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 40, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 40, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 40, type = "Ljung-Box")$p.value)
}
analyze_block_27 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 45, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 45, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 45, type = "Ljung-Box")$p.value)
}
analyze_block_28 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 50, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 50, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 50, type = "Ljung-Box")$p.value)
}
analyze_block_29 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 55, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 55, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 55, type = "Ljung-Box")$p.value)
}
analyze_block_30 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 60, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 60, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 60, type = "Ljung-Box")$p.value)
}
analyze_block_31 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 65, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 65, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 65, type = "Ljung-Box")$p.value)
}
analyze_block_32 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 70, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 70, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 70, type = "Ljung-Box")$p.value)
}
analyze_block_33 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 75, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 75, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 75, type = "Ljung-Box")$p.value)
}
analyze_block_34 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 80, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 80, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 80, type = "Ljung-Box")$p.value)
}
analyze_block_35 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 85, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 85, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 85, type = "Ljung-Box")$p.value)
}
analyze_block_36 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 90, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 90, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 90, type = "Ljung-Box")$p.value)
}
analyze_block_37 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 95, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 95, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 95, type = "Ljung-Box")$p.value)
}
analyze_block_38 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 100, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 100, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 100, type = "Ljung-Box")$p.value)
}
analyze_block_39 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 105, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 105, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 105, type = "Ljung-Box")$p.value)
}
analyze_block_40 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 110, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 110, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 110, type = "Ljung-Box")$p.value)
}
analyze_block_41 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 115, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 115, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 115, type = "Ljung-Box")$p.value)
}
analyze_block_42 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 120, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 120, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 120, type = "Ljung-Box")$p.value)
}
analyze_block_43 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 125, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 125, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 125, type = "Ljung-Box")$p.value)
}
analyze_block_44 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 130, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 130, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 130, type = "Ljung-Box")$p.value)
}
analyze_block_45 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 135, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 135, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 135, type = "Ljung-Box")$p.value)
}
analyze_block_46 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 140, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 140, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 140, type = "Ljung-Box")$p.value)
}
analyze_block_47 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 145, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 145, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 145, type = "Ljung-Box")$p.value)
}
analyze_block_48 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 150, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 150, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 150, type = "Ljung-Box")$p.value)
}
analyze_block_49 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 155, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 155, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 155, type = "Ljung-Box")$p.value)
}
analyze_block_50 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 160, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 160, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 160, type = "Ljung-Box")$p.value)
}
analyze_block_51 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 165, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 165, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 165, type = "Ljung-Box")$p.value)
}
analyze_block_52 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 170, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 170, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 170, type = "Ljung-Box")$p.value)
}
analyze_block_53 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 175, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 175, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 175, type = "Ljung-Box")$p.value)
}
analyze_block_54 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 180, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 180, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 180, type = "Ljung-Box")$p.value)
}
analyze_block_55 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 185, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 185, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 185, type = "Ljung-Box")$p.value)
}
analyze_block_56 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 190, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 190, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 190, type = "Ljung-Box")$p.value)
}
analyze_block_57 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 195, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 195, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 195, type = "Ljung-Box")$p.value)
}
analyze_block_58 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 200, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 200, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 200, type = "Ljung-Box")$p.value)
}
analyze_block_59 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 205, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 205, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 205, type = "Ljung-Box")$p.value)
}
analyze_block_60 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 210, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 210, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 210, type = "Ljung-Box")$p.value)
}
analyze_block_61 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 215, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 215, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 215, type = "Ljung-Box")$p.value)
}
analyze_block_62 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 220, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 220, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 220, type = "Ljung-Box")$p.value)
}
analyze_block_63 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 225, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 225, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 225, type = "Ljung-Box")$p.value)
}
analyze_block_64 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 230, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 230, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 230, type = "Ljung-Box")$p.value)
}
analyze_block_65 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 235, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 235, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 235, type = "Ljung-Box")$p.value)
}
analyze_block_66 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 240, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 240, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 240, type = "Ljung-Box")$p.value)
}
analyze_block_67 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 245, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 245, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 245, type = "Ljung-Box")$p.value)
}
analyze_block_68 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 250, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 250, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 250, type = "Ljung-Box")$p.value)
}
analyze_block_69 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 255, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 255, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 255, type = "Ljung-Box")$p.value)
}
analyze_block_70 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 260, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 260, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 260, type = "Ljung-Box")$p.value)
}
analyze_block_71 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 265, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 265, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 265, type = "Ljung-Box")$p.value)
}
analyze_block_72 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 270, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 270, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 270, type = "Ljung-Box")$p.value)
}
analyze_block_73 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 275, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 275, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 275, type = "Ljung-Box")$p.value)
}
analyze_block_74 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 280, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 280, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 280, type = "Ljung-Box")$p.value)
}
analyze_block_75 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 285, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 285, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 285, type = "Ljung-Box")$p.value)
}
analyze_block_76 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 290, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 290, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 290, type = "Ljung-Box")$p.value)
}
analyze_block_77 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 295, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 295, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 295, type = "Ljung-Box")$p.value)
}
analyze_block_78 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 300, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 300, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 300, type = "Ljung-Box")$p.value)
}
analyze_block_79 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 305, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 305, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 305, type = "Ljung-Box")$p.value)
}
analyze_block_80 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 310, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 310, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 310, type = "Ljung-Box")$p.value)
}
analyze_block_81 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 315, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 315, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 315, type = "Ljung-Box")$p.value)
}
analyze_block_82 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 320, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 320, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 320, type = "Ljung-Box")$p.value)
}
analyze_block_83 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 325, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 325, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 325, type = "Ljung-Box")$p.value)
}
analyze_block_84 <- function(d) {
  list(ljung_box_x1 = Box.test(d$x1, lag = 330, type = "Ljung-Box")$p.value, ljung_box_x2 = Box.test(d$x2, lag = 330, type = "Ljung-Box")$p.value, ljung_box_x3 = Box.test(d$x3, lag = 33
