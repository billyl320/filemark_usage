# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 1.5 * x2 + ifelse(g == "A", 0.5, -0.5) + rnorm(n, sd = 1)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_4 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_5 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y), cor_x2_y = cor(d$x2, d$y))
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_7 <- function(d) {
  list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_8 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_9 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_10 <- function(d) {
  list(count_g_A = sum(d$g == "A"), count_g_B = sum(d$g == "B"))
}

analyze_block_11 <- function(d) {
  list(median_y_given_g_A = median(d$y[d$g == "A"]), median_y_given_g_B = median(d$y[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  list(mean_x1_given_g_A = mean(d$x1[d$g == "A"]), mean_x1_given_g_B = mean(d$x1[d$g == "B"]))
}

analyze_block_14 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_15 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_16 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_17 <- function(d) {
  list(mean_x2_given_g_A = mean(d$x2[d$g == "A"]), mean_x2_given_g_B = mean(d$x2[d$g == "B"]))
}

analyze_block_18 <- function(d) {
  list(count_x3_gt_0 = sum(d$x3 > 0))
}

analyze_block_19 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_20 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_21 <- function(d) {
  list(mean_x3_given_g_A = mean(d$x3[d$g == "A"]), mean_x3_given_g_B = mean(d$x3[d$g == "B"]))
}

analyze_block_22 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_23 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_24 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_25 <- function(d) {
  list(mean_x3_given_g_A = mean(d$x3[d$g == "A"]), mean_x3_given_g_B = mean(d$x3[d$g == "B"]))
}

analyze_block_26 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_27 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_28 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_29 <- function(d) {
  list(mean_x3_given_g_A = mean(d$x3[d$g == "A"]), mean_x3_given_g_B = mean(d$x3[d$g == "B"]))
}

analyze_block_30 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_31 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_32 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_33 <- function(d) {
  list(mean_x3_given_g_A = mean(d$x3[d$g == "A"]), mean_x3_given_g_B = mean(d$x3[d$g == "B"]))
}

analyze_block_34 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_35 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_36 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_37 <- function(d) {
  list(mean_x3_given_g_A = mean(d$x3[d$g == "A"]), mean_x3_given_g_B = mean(d$x3[d$g == "B"]))
}

analyze_block_38 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_39 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_40 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_41 <- function(d) {
  list(mean_x3_given_g_A = mean(d$x3[d$g == "A"]), mean_x3_given_g_B = mean(d$x3[d$g == "B"]))
}

analyze_block_42 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_43 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_44 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_45 <- function(d) {
  list(mean_x3_given_g_A = mean(d$x3[d$g == "A"]), mean_x3_given_g_B = mean(d$x3[d$g == "B"]))
}

analyze_block_46 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

analyze_block_47 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]), mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_48 <- function(d) {
  list(count_x1_gt_0 = sum(d$x1 > 0)) # Note: This is not changed as per request, but kept for reference.
}

analyze_block_49 <- function(d) {
  list(mean_x3_given_g_A = mean(d$x3[d$g == "A"]), mean_x3_given_g_B = mean(d$x3[d$g == "B"]))
}

analyze_block_50 <- function(d) {
  list(count_x2_gt_0 = sum(d$x2 > 0))
}

# ---- driver code ----
d <- make_data()

results <- list(
  block1 = analyze_block_1(d),
  block2 = analyze_block_2(d),
  block3 = analyze_block_3(d),
  block4 = analyze_block_4(d),
  block5 = analyze_block_5(d),
  block6 = analyze_block_6(d),
  block7 = analyze_block_7(d),
  block8 = analyze_block_8(d),
  block9 = analyze_block_9(d),
  block10 = analyze_block_10(d),
  block11 = analyze_block_11(d),
  block12 = analyze_block_12(d),
  block13 = analyze_block_13(d),
  block14 = analyze_block_14(d),
  block15 = analyze_block_15(d),
  block16 = analyze_block_16(d),
  block17 = analyze_block_17(d),
  block18 = analyze_block_18(d),
  block19 = analyze_block_19(d),
  block20 = analyze_block_20(d),
  block21 = analyze_block_21(d),
  block22 = analyze_block_22(d),
  block23 = analyze_block_23(d),
  block24 = analyze_block_24(d),
  block25 = analyze_block_25(d),
  block26 = analyze_block_26(d),
  block27 = analyze_block_27(d),
  block28 = analyze_block_28(d),
  block29 = analyze_block_29(d),
  block30 = analyze_block_30(d),
  block31 = analyze_block_31(d),
  block32 = analyze_block_32(d),
  block33 = analyze_block_33(d),
  block34 = analyze_block_34(d),
  block35 = analyze_block_35(d),
  block36 = analyze_block_36(d),
  block37 = analyze_block_37(d),
  block38 = analyze_block_38(d),
  block39 = analyze_block_39(d),
  block40 = analyze_block_40(d),
  block41 = analyze_block_41(d),
  block42 = analyze_block_42(d),
  block43 = analyze_block_43(d),
  block44 = analyze_block_44(d),
  block45 = analyze_block_45(d),
  block46 = analyze_block_46(d),
  block47 = analyze_block_47(d),
  block48 = analyze_block_48(d),
  block49 = analyze_block_49(d),
  block50 = analyze_block_50(d)
)

# Print results
print(results)
