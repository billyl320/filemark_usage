# ---- data generation ----
make_data <- function() {
  n <- sample(10:20, 1)
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = factor(sample(c("A", "B"), n, replace = TRUE))
  )
  
  # Introduce NA values in x3
  d$x3 <- ifelse(runif(n) < 0.1, NA, rnorm(n))
  
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_3 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_4 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y), cor_x2_y = cor(d$x2, d$y))
}

analyze_block_5 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_6 <- function(d) {
  list(range_x1 = range(d$x1))
}

analyze_block_7 <- function(d) {
  list(median_y = median(d$y))
}

analyze_block_8 <- function(d) {
  list(sd_g_A = sd(d$y[d$g == "A"], na.rm = TRUE), sd_g_B = sd(d$y[d$g == "B"], na.rm = TRUE))
}

analyze_block_9 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 + d$x2))
}

analyze_block_10 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_11 <- function(d) {
  list(count_y_pos = sum(d$y > 0), count_y_neg = sum(d$y < 0))
}

analyze_block_12 <- function(d) {
  list(mean_g_A = mean(d$y[d$g == "A"], na.rm = TRUE), mean_g_B = mean(d$y[d$g == "B"], na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  list(range_y = range(d$y))
}

analyze_block_14 <- function(d) {
  list(median_x1 = median(d$x1))
}

analyze_block_15 <- function(d) {
  list(sd_x1_x2 = sd(d$x1 + d$x2))
}

analyze_block_16 <- function(d) {
  list(mean_x1_g_A = mean(d$x1[d$g == "A"], na.rm = TRUE), mean_x1_g_B = mean(d$x1[d$g == "B"], na.rm = TRUE))
}

analyze_block_17 <- function(d) {
  list(sd_y_g_A = sd(d$y[d$g == "A"], na.rm = TRUE), sd_y_g_B = sd(d$y[d$g == "B"], na.rm = TRUE))
}

analyze_block_18 <- function(d) {
  list(mean_x2_g_A = mean(d$x2[d$g == "A"], na.rm = TRUE), mean_x2_g_B = mean(d$x2[d$g == "B"], na.rm = TRUE))
}

analyze_block_19 <- function(d) {
  list(sd_x2_g_A = sd(d$x2[d$g == "A"], na.rm = TRUE), sd_x2_g_B = sd(d$x2[d$g == "B"], na.rm = TRUE))
}

analyze_block_20 <- function(d) {
  list(mean_y_g_A = mean(d$y[d$g == "A"], na.rm = TRUE), mean_y_g_B = mean(d$y[d$g == "B"], na.rm = TRUE))
}

analyze_block_21 <- function(d) {
  list(sd_y_g_A = sd(d$y[d$g == "A"], na.rm = TRUE), sd_y_g_B = sd(d$y[d$g == "B"], na.rm = TRUE))
}

analyze_block_22 <- function(d) {
  list(mean_x1_x2_g_A = mean(d$x1 + d$x2)[d$g == "A"], mean_x1_x2_g_B = mean(d$x1 + d$x2)[d$g == "B"])
}

analyze_block_23 <- function(d) {
  list(sd_x1_x2_g_A = sd(d$x1 + d$x2)[d$g == "A"], sd_x1_x2_g_B = sd(d$x1 + d$x2)[d$g == "B"])
}

analyze_block_24 <- function(d) {
  list(mean_x3_g_A = mean(d$x3[d$g == "A"], na.rm = TRUE), mean_x3_g_B = mean(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_25 <- function(d) {
  list(sd_x3_g_A = sd(d$x3[d$g == "A"], na.rm = TRUE), sd_x3_g_B = sd(d$x3[d$g == "B"], na.rm = TRUE))
}

analyze_block_26 <- function(d) {
  list(mean_y_pos = mean(d$y[d$y > 0]), mean_y_neg = mean(d$y[d$y < 0]))
}

analyze_block_27 <- function(d) {
  list(sd_y_pos = sd(d$y[d$y > 0]), sd_y_neg = sd(d$y[d$y < 0]))
}

analyze_block_28 <- function(d) {
  list(mean_x1_pos = mean(d$x1[d$y > 0]), mean_x1_neg = mean(d$x1[d$y < 0]))
}

analyze_block_29 <- function(d) {
  list(sd_x1_pos = sd(d$x1[d$y > 0]), sd_x1_neg = sd(d$x1[d$y < 0]))
}

analyze_block_30 <- function(d) {
  list(mean_x2_pos = mean(d$x2[d$y > 0]), mean_x2_neg = mean(d$x2[d$y < 0]))
}

analyze_block_31 <- function(d) {
  list(sd_x2_pos = sd(d$x2[d$y > 0]), sd_x2_neg = sd(d$x2[d$y < 0]))
}

analyze_block_32 <- function(d) {
  list(mean_x3_pos = mean(d$x3[d$y > 0], na.rm = TRUE), mean_x3_neg = mean(d$x3[d$y < 0], na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  list(sd_x3_pos = sd(d$x3[d$y > 0], na.rm = TRUE), sd_x3_neg = sd(d$x3[d$y < 0], na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  list(mean_y_g_A_pos = mean(d$y[d$g == "A" & d$y > 0]), mean_y_g_B_pos = mean(d$y[d$g == "B" & d$y > 0]))
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_36 <- function(d) {
  list(mean_y_g_A_neg = mean(d$y[d$g == "A" & d$y < 0]), mean_y_g_B_neg = mean(d$y[d$g == "B" & d$y < 0]))
}

analyze_block_37 <- function(d) {
  list(sd_y_g_A_pos = sd(d$y[d$g == "A" & d$y > 0]), sd_y_g_B_pos = sd(d$y[d$g == "B" & d$y > 0]))
}

analyze_block_38 <- function(d) {
  list(sd_y_g_A_neg = sd(d$y[d$g == "A" & d$y < 0]), sd_y_g_B_neg = sd(d$y[d$g == "B" & d$y < 0]))
}

analyze_block_39 <- function(d) {
  list(mean_x1_g_A_pos = mean(d$x1[d$g == "A" & d$y > 0]), mean_x1_g_B_pos = mean(d$x1[d$g == "B" & d$y > 0]))
}

analyze_block_40 <- function(d) {
  list(mean_x1_g_A_neg = mean(d$x1[d$g == "A" & d$y < 0]), mean_x1_g_B_neg = mean(d$x1[d$g == "B" & d$y < 0]))
}

analyze_block_41 <- function(d) {
  list(sd_x1_g_A_pos = sd(d$x1[d$g == "A" & d$y > 0]), sd_x1_g_B_pos = sd(d$x1[d$g == "B" & d$y > 0]))
}

analyze_block_42 <- function(d) {
  list(sd_x1_g_A_neg = sd(d$x1[d$g == "A" & d$y < 0]), sd_x1_g_B_neg = sd(d$x1[d$g == "B" & d$y < 0]))
}

analyze_block_43 <- function(d) {
  list(mean_x2_g_A_pos = mean(d$x2[d$g == "A" & d$y > 0]), mean_x2_g_B_pos = mean(d$x2[d$g == "B" & d$y > 0]))
}

analyze_block_44 <- function(d) {
  list(mean_x2_g_A_neg = mean(d$x2[d$g == "A" & d$y < 0]), mean_x2_g_B_neg = mean(d$x2[d$g == "B" & d$y < 0]))
}

analyze_block_45 <- function(d) {
  list(sd_x2_g_A_pos = sd(d$x2[d$g == "A" & d$y > 0]), sd_x2_g_B_pos = sd(d$x2[d$g == "B" & d$y > 0]))
}

analyze_block_46 <- function(d) {
  list(sd_x2_g_A_neg = sd(d$x2[d$g == "A" & d$y < 0]), sd_x2_g_B_neg = sd(d$x2[d$g == "B" & d$y < 0]))
}

analyze_block_47 <- function(d) {
  list(mean_x3_g_A_pos = mean(d$x3[d$g == "A" & d$y > 0], na.rm = TRUE), mean_x3_g_B_pos = mean(d$x3[d$g == "B" & d$y > 0], na.rm = TRUE))
}

analyze_block_48 <- function(d) {
  list(mean_x3_g_A_neg = mean(d$x3[d$g == "A" & d$y < 0], na.rm = TRUE), mean_x3_g_B_neg = mean(d$x3[d$g == "B" & d$y < 0], na.rm = TRUE))
}

analyze_block_49 <- function(d) {
  list(sd_x3_g_A_pos = sd(d$x3[d$g == "A" & d$y > 0], na.rm = TRUE), sd_x3_g_B_pos = sd(d$x3[d$g == "B" & d$y > 0], na.rm = TRUE))
}

analyze_block_50 <- function(d) {
  list(sd_x3_g_A_neg = sd(d$x3[d$g == "A" & d$y < 0], na.rm = TRUE), sd_x3_g_B_neg = sd(d$x3[d$g == "B" & d$y < 0], na.rm = TRUE))
}

# ---- driver code ----
set.seed(42)  # For reproducibility

d <- make_data()

res <- list(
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

# Print results
print(res)
