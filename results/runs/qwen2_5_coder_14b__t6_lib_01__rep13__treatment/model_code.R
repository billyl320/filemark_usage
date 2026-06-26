# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(correlation = cor(d$x1, d$y))
}

analyze_block_3 <- function(d) {
  list(count_gA = sum(d$g == "A"), count_gB = sum(d$g == "B"))
}

analyze_block_4 <- function(d) {
  list(mean_y_gA = mean(d$y[d$g == "A"]), mean_y_gB = mean(d$y[d$g == "B"]))
}

analyze_block_5 <- function(d) {
  list(median_x1 = median(d$x1), median_x2 = median(d$x2))
}

analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_7 <- function(d) {
  list(count_x1_positive = sum(d$x1 > 0))
}

analyze_block_8 <- function(d) {
  list(mean_x1_gA = mean(d$x1[d$g == "A"]), mean_x1_gB = mean(d$x1[d$g == "B"]))
}

analyze_block_9 <- function(d) {
  list(count_y_positive = sum(d$y > 0))
}

analyze_block_10 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_11 <- function(d) {
  list(sd_x2 = sd(d$x2))
}

analyze_block_12 <- function(d) {
  list(count_x2_negative = sum(d$x2 < 0))
}

analyze_block_13 <- function(d) {
  list(mean_y_given_x1_positive = mean(d$y[d$x1 > 0]))
}

analyze_block_14 <- function(d) {
  list(sd_x1_gA = sd(d$x1[d$g == "A"]), sd_x1_gB = sd(d$x1[d$g == "B"]))
}

analyze_block_15 <- function(d) {
  list(mean_y_given_x2_negative = mean(d$y[d$x2 < 0]))
}

analyze_block_16 <- function(d) {
  list(count_y_negative = sum(d$y < 0))
}

analyze_block_17 <- function(d) {
  list(mean_x2_gA = mean(d$x2[d$g == "A"]), mean_x2_gB = mean(d$x2[d$g == "B"]))
}

analyze_block_18 <- function(d) {
  list(sd_y_given_gA = sd(d$y[d$g == "A"]), sd_y_given_gB = sd(d$y[d$g == "B"]))
}

analyze_block_19 <- function(d) {
  list(mean_x1_given_y_positive = mean(d$x1[d$y > 0]))
}

analyze_block_20 <- function(d) {
  list(sd_x2_gA = sd(d$x2[d$g == "A"]), sd_x2_gB = sd(d$x2[d$g == "B"]))
}

analyze_block_21 <- function(d) {
  list(mean_x2_given_y_negative = mean(d$x2[d$y < 0]))
}

analyze_block_22 <- function(d) {
  list(count_x1_negative = sum(d$x1 < 0))
}

analyze_block_23 <- function(d) {
  list(mean_y_given_x1_negative = mean(d$y[d$x1 < 0]))
}

analyze_block_24 <- function(d) {
  list(sd_y_given_x1_positive = sd(d$y[d$x1 > 0]), sd_y_given_x1_negative = sd(d$y[d$x1 < 0]))
}

analyze_block_25 <- function(d) {
  list(mean_x1_given_y_negative = mean(d$x1[d$y < 0]))
}

analyze_block_26 <- function(d) {
  list(count_y_greater_than_mean = sum(d$y > mean(d$y)))
}

analyze_block_27 <- function(d) {
  list(mean_y_given_x2_positive = mean(d$y[d$x2 > 0]))
}

analyze_block_28 <- function(d) {
  list(sd_y_given_x2_negative = sd(d$y[d$x2 < 0]))
}

analyze_block_29 <- function(d) {
  list(mean_x1_given_x2_positive = mean(d$x1[d$x2 > 0]))
}

analyze_block_30 <- function(d) {
  list(count_x1_greater_than_mean = sum(d$x1 > mean(d$x1)))
}

analyze_block_31 <- function(d) {
  list(mean_y_given_x2_greater_than_mean = mean(d$y[d$x2 > mean(d$x2)]))
}

analyze_block_32 <- function(d) {
  list(sd_y_given_x2_greater_than_mean = sd(d$y[d$x2 > mean(d$x2)]))
}

analyze_block_33 <- function(d) {
  list(mean_x1_given_x2_greater_than_mean = mean(d$x1[d$x2 > mean(d$x2)]))
}

analyze_block_34 <- function(d) {
  list(count_y_less_than_mean = sum(d$y < mean(d$y)))
}

analyze_block_35 <- function(d) {
  list(count_x1_greater_than_one = sum(d$x1 > 1))  # Updated
}

analyze_block_36 <- function(d) {
  list(mean_y_given_x1_greater_than_one = mean(d$y[d$x1 > 1]))
}

analyze_block_37 <- function(d) {
  list(sd_y_given_x1_greater_than_one = sd(d$y[d$x1 > 1]))
}

analyze_block_38 <- function(d) {
  list(mean_x2_given_x1_greater_than_one = mean(d$x2[d$x1 > 1]))
}

analyze_block_39 <- function(d) {
  list(count_y_greater_than_two = sum(d$y > 2))
}

analyze_block_40 <- function(d) {
  list(mean_y_given_x1_less_than_one = mean(d$y[d$x1 < 1]))
}

analyze_block_41 <- function(d) {
  list(sd_y_given_x1_less_than_one = sd(d$y[d$x1 < 1]))
}

analyze_block_42 <- function(d) {
  list(mean_x2_given_x1_less_than_one = mean(d$x2[d$x1 < 1]))
}

analyze_block_43 <- function(d) {
  list(count_y_greater_than_three = sum(d$y > 3))
}

analyze_block_44 <- function(d) {
  list(mean_y_given_x1_equal_to_zero = mean(d$y[d$x1 == 0]))
}

analyze_block_45 <- function(d) {
  list(sd_y_given_x1_equal_to_zero = sd(d$y[d$x1 == 0]))
}

analyze_block_46 <- function(d) {
  list(mean_x2_given_x1_equal_to_zero = mean(d$x2[d$x1 == 0]))
}

analyze_block_47 <- function(d) {
  list(count_y_greater_than_four = sum(d$y > 4))
}

analyze_block_48 <- function(d) {
  list(mean_y_gA = mean(d$y[d$g == "A"]), mean_y_gB = mean(d$y[d$g == "B"]))  # Updated
}

analyze_block_49 <- function(d) {
  list(sd_y_gA = sd(d$y[d$g == "A"]), sd_y_gB = sd(d$y[d$g == "B"]))
}

analyze_block_50 <- function(d) {
  list(mean_x1_given_y_greater_than_five = mean(d$x1[d$y > 5]))
}

analyze_block_51 <- function(d) {
  list(sd_y_given_y_greater_than_five = sd(d$y[d$y > 5]))
}

analyze_block_52 <- function(d) {
  list(mean_x2_given_y_greater_than_five = mean(d$x2[d$y > 5]))
}

analyze_block_53 <- function(d) {
  list(count_y_greater_than_six = sum(d$y > 6))
}

analyze_block_54 <- function(d) {
  list(mean_y_given_y_less_than_zero = mean(d$y[d$y < 0]))
}

analyze_block_55 <- function(d) {
  list(sd_y_given_y_less_than_zero = sd(d$y[d$y < 0]))
}

analyze_block_56 <- function(d) {
  list(mean_x2_given_y_less_than_zero = mean(d$x2[d$y < 0]))
}

analyze_block_57 <- function(d) {
  list(count_y_greater_than_seven = sum(d$y > 7))
}

analyze_block_58 <- function(d) {
  list(mean_y_given_x1_greater_than_two = mean(d$y[d$x1 > 2]))
}

analyze_block_59 <- function(d) {
  list(sd_y_given_x1_greater_than_two = sd(d$y[d$x1 > 2]))
}

analyze_block_60 <- function(d) {
  list(mean_x2_given_x1_greater_than_two = mean(d$x2[d$x1 > 2]))
}

# Additional blocks can be added similarly

# ---- driver code ----
d <- make_data()

res <- list(
  block_1 = analyze_block_1(d),
  block_2 = analyze_block_2(d),
  block_3 = analyze_block_3(d),
  block_4 = analyze_block_4(d),
  block_5 = analyze_block_5(d),
  block_6 = analyze_block_6(d),
  block_7 = analyze_block_7(d),
  block_8 = analyze_block_8(d),
  block_9 = analyze_block_9(d),
  block_10 = analyze_block_10(d),
  block_11 = analyze_block_11(d),
  block_12 = analyze_block_12(d),
  block_13 = analyze_block_13(d),
  block_14 = analyze_block_14(d),
  block_15 = analyze_block_15(d),
  block_16 = analyze_block_16(d),
  block_17 = analyze_block_17(d),
  block_18 = analyze_block_18(d),
  block_19 = analyze_block_19(d),
  block_20 = analyze_block_20(d),
  block_21 = analyze_block_21(d),
  block_22 = analyze_block_22(d),
  block_23 = analyze_block_23(d),
  block_24 = analyze_block_24(d),
  block_25 = analyze_block_25(d),
  block_26 = analyze_block_26(d),
  block_27 = analyze_block_27(d),
  block_28 = analyze_block_28(d),
  block_29 = analyze_block_29(d),
  block_30 = analyze_block_30(d),
  block_31 = analyze_block_31(d),
  block_32 = analyze_block_32(d),
  block_33 = analyze_block_33(d),
  block_34 = analyze_block_34(d),
  block_35 = analyze_block_35(d),  # Updated
  block_36 = analyze_block_36(d),
  block_37 = analyze_block_37(d),
  block_38 = analyze_block_38(d),
  block_39 = analyze_block_39(d),
  block_40 = analyze_block_40(d),
  block_41 = analyze_block_41(d),
  block_42 = analyze_block_42(d),
  block_43 = analyze_block_43(d),
  block_44 = analyze_block_44(d),
  block_45 = analyze_block_45(d),
  block_46 = analyze_block_46(d),
  block_47 = analyze_block_47(d),
  block_48 = analyze_block_48(d),  # Updated
  block_49 = analyze_block_49(d),
  block_50 = analyze_block_50(d),
  block_51 = analyze_block_51(d),
  block_52 = analyze_block_52(d),
  block_53 = analyze_block_53(d),
  block_54 = analyze_block_54(d),
  block_55 = analyze_block_55(d),
  block_56 = analyze_block_56(d),
  block_57 = analyze_block_57(d),
  block_58 = analyze_block_58(d),
  block_59 = analyze_block_59(d),
  block_60 = analyze_block_60(d)
)

# Print results
print(res)
