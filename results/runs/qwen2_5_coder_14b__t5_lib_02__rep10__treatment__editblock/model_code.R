# ---- data generation ----

make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  g <- sample(c("A", "B", "C"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), var_x1 = var(d$x1))
}

analyze_block_3 <- function(d) {
  list(range_x1 = range(d$x1))
}

analyze_block_4 <- function(d) {
  list(mean_x2 = mean(d$x2), median_x2 = median(d$x2))
}

analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2), var_x2 = var(d$x2))
}

analyze_block_6 <- function(d) {
  list(range_x2 = range(d$x2))
}

analyze_block_7 <- function(d) {
  list(mean_y = mean(d$y), median_y = median(d$y))
}

analyze_block_8 <- function(d) {
  list(sd_y = sd(d$y), var_y = var(d$y))
}

analyze_block_9 <- function(d) {
  list(range_y = range(d$y))
}

analyze_block_10 <- function(d) {
  list(mean_gA = mean(d$y[d$g == "A"]), median_gA = median(d$y[d$g == "A"]))
}

analyze_block_11 <- function(d) {
  list(sd_gA = sd(d$y[d$g == "A"]), var_gA = var(d$y[d$g == "A"]))
}

analyze_block_12 <- function(d) {
  list(range_gA = range(d$y[d$g == "A"]))
}

analyze_block_13 <- function(d) {
  list(mean_gB = mean(d$y[d$g == "B"]), median_gB = median(d$y[d$g == "B"]))
}

analyze_block_14 <- function(d) {
  list(sd_gB = sd(d$y[d$g == "B"]), var_gB = var(d$y[d$g == "B"]))
}

analyze_block_15 <- function(d) {
  list(range_gB = range(d$y[d$g == "B"]))
}

analyze_block_16 <- function(d) {
  list(mean_gC = mean(d$y[d$g == "C"]), median_gC = median(d$y[d$g == "C"]))
}

analyze_block_17 <- function(d) {
  list(sd_gC = sd(d$y[d$g == "C"]), var_gC = var(d$y[d$g == "C"]))
}

analyze_block_18 <- function(d) {
  list(range_gC = range(d$y[d$g == "C"]))
}

analyze_block_19 <- function(d) {
  list(mean_x1_gA = mean(d$x1[d$g == "A"]), median_x1_gA = median(d$x1[d$g == "A"]))
}

analyze_block_20 <- function(d) {
  list(sd_x1_gA = sd(d$x1[d$g == "A"]), var_x1_gA = var(d$x1[d$g == "A"]))
}

analyze_block_21 <- function(d) {
  list(range_x1_gA = range(d$x1[d$g == "A"]))
}

analyze_block_22 <- function(d) {
  list(mean_x1_gB = mean(d$x1[d$g == "B"]), median_x1_gB = median(d$x1[d$g == "B"]))
}

analyze_block_23 <- function(d) {
  list(sd_x1_gB = sd(d$x1[d$g == "B"]), var_x1_gB = var(d$x1[d$g == "B"]))
}

analyze_block_24 <- function(d) {
  list(range_x1_gB = range(d$x1[d$g == "B"]))
}

analyze_block_25 <- function(d) {
  list(mean_x1_gC = mean(d$x1[d$g == "C"]), median_x1_gC = median(d$x1[d$g == "C"]))
}

analyze_block_26 <- function(d) {
  list(sd_x1_gC = sd(d$x1[d$g == "C"]), var_x1_gC = var(d$x1[d$g == "C"]))
}

analyze_block_27 <- function(d) {
  list(range_x1_gC = range(d$x1[d$g == "C"]))
}

analyze_block_28 <- function(d) {
  list(mean_x2_gA = mean(d$x2[d$g == "A"]), median_x2_gA = median(d$x2[d$g == "A"]))
}

analyze_block_29 <- function(d) {
  list(sd_x2_gA = sd(d$x2[d$g == "A"]), var_x2_gA = var(d$x2[d$g == "A"]))
}

analyze_block_30 <- function(d) {
  list(range_x2_gA = range(d$x2[d$g == "A"]))
}

analyze_block_31 <- function(d) {
  list(mean_x2_gB = mean(d$x2[d$g == "B"]), median_x2_gB = median(d$x2[d$g == "B"]))
}

analyze_block_32 <- function(d) {
  list(sd_x2_gB = sd(d$x2[d$g == "B"]), var_x2_gB = var(d$x2[d$g == "B"]))
}

analyze_block_33 <- function(d) {
  list(range_x2_gB = range(d$x2[d$g == "B"]))
}

analyze_block_34 <- function(d) {
  list(mean_x2_gC = mean(d$x2[d$g == "C"]), median_x2_gC = median(d$x2[d$g == "C"]))
}

analyze_block_35 <- function(d) {
  list(sd_x2_gC = sd(d$x2[d$g == "C"]), var_x2_gC = var(d$x2[d$g == "C"]))
}

analyze_block_36 <- function(d) {
  list(range_x2_gC = range(d$x2[d$g == "C"]))
}

analyze_block_37 <- function(d) {
  list(mean_y_gA = mean(d$y[d$g == "A"]), median_y_gA = median(d$y[d$g == "A"]))
}

analyze_block_38 <- function(d) {
  list(sd_y_gA = sd(d$y[d$g == "A"]), var_y_gA = var(d$y[d$g == "A"]))
}

analyze_block_39 <- function(d) {
  list(range_y_gA = range(d$y[d$g == "A"]))
}

analyze_block_40 <- function(d) {
  list(mean_y_gB = mean(d$y[d$g == "B"]), median_y_gB = median(d$y[d$g == "B"]))
}

analyze_block_41 <- function(d) {
  list(sd_y_gB = sd(d$y[d$g == "B"]), var_y_gB = var(d$y[d$g == "B"]))
}

analyze_block_42 <- function(d) {
  list(range_y_gB = range(d$y[d$g == "B"]))
}

analyze_block_43 <- function(d) {
  list(mean_y_gC = mean(d$y[d$g == "C"]), median_y_gC = median(d$y[d$g == "C"]))
}

analyze_block_44 <- function(d) {
  list(sd_y_gC = sd(d$y[d$g == "C"]), var_y_gC = var(d$y[d$g == "C"]))
}

analyze_block_45 <- function(d) {
  list(range_y_gC = range(d$y[d$g == "C"]))
}

analyze_block_46 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 * d$x2), median_x1_x2 = median(d$x1 * d$x2))
}

analyze_block_47 <- function(d) {
  list(sd_x1_x2 = sd(d$x1 * d$x2), var_x1_x2 = var(d$x1 * d$x2))
}

analyze_block_48 <- function(d) {
  list(range_x1_x2 = range(d$x1 * d$x2))
}

analyze_block_49 <- function(d) {
  list(mean_y_x1 = mean(d$y * d$x1), median_y_x1 = median(d$y * d$x1))
}

analyze_block_50 <- function(d) {
  list(sd_y_x1 = sd(d$y * d$x1), var_y_x1 = var(d$y * d$x1))
}

analyze_block_51 <- function(d) {
  list(range_y_x1 = range(d$y * d$x1))
}

analyze_block_52 <- function(d) {
  list(mean_y_x2 = mean(d$y * d$x2), median_y_x2 = median(d$y * d$x2))
}

analyze_block_53 <- function(d) {
  list(sd_y_x2 = sd(d$y * d$x2), var_y_x2 = var(d$y * d$x2))
}

analyze_block_54 <- function(d) {
  list(range_y_x2 = range(d$y * d$x2))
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
  analyze_block_50(d),
  analyze_block_51(d),
  analyze_block_52(d),
  analyze_block_53(d),
  analyze_block_54(d)
)

# Print results
print(res_list)
