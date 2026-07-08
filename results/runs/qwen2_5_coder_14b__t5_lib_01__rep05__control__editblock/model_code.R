# ---- make_data function ----
make_data <- function() {
    n <- sample(50:100, 1)
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- runif(n, min = 0, max = 100)
    g <- factor(sample(letters[1:3], n, replace = TRUE))
    y <- x1 + x2 + rnorm(n, sd = 5)
    data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analyze_block functions ----
analyze_block_1 <- function(d) {
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
    list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_3 <- function(d) {
    list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
    list(count_g_a = sum(d$g == "a"), count_g_b = sum(d$g == "b"), count_g_c = sum(d$g == "c"))
}

analyze_block_5 <- function(d) {
    list(mean_x2_given_g_a = mean(d$x2[d$g == "a"]), 
         mean_x2_given_g_b = mean(d$x2[d$g == "b"]),
         mean_x2_given_g_c = mean(d$x2[d$g == "c"]))
}

analyze_block_6 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_7 <- function(d) {
    list(sd_x1_given_g_a = sd(d$x1[d$g == "a"]), 
         sd_x1_given_g_b = sd(d$x1[d$g == "b"]),
         sd_x1_given_g_c = sd(d$x1[d$g == "c"]))
}

analyze_block_8 <- function(d) {
    list(sd_y_given_g_a = sd(d$y[d$g == "a"]), 
         sd_y_given_g_b = sd(d$y[d$g == "b"]),
         sd_y_given_g_c = sd(d$y[d$g == "c"]))
}

analyze_block_9 <- function(d) {
    list(correlation_xy_given_g_a = cor(d$x1[d$g == "a"], d$y[d$g == "a"]), 
         correlation_xy_given_g_b = cor(d$x1[d$g == "b"], d$y[d$g == "b"]),
         correlation_xy_given_g_c = cor(d$x1[d$g == "c"], d$y[d$g == "c"]))
}

analyze_block_10 <- function(d) {
    list(count_x1_gt_50 = sum(d$x1 > 50))
}

analyze_block_11 <- function(d) {
    list(count_y_gt_100 = sum(d$y > 100))
}

analyze_block_12 <- function(d) {
    list(mean_x1_given_g_a = mean(d$x1[d$g == "a"]), 
         mean_x1_given_g_b = mean(d$x1[d$g == "b"]),
         mean_x1_given_g_c = mean(d$x1[d$g == "c"]))
}

analyze_block_13 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_14 <- function(d) {
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_15 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_16 <- function(d) {
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_17 <- function(d) {
    list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_18 <- function(d) {
    list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_19 <- function(d) {
    list(count_g_a = sum(d$g == "a"), count_g_b = sum(d$g == "b"), count_g_c = sum(d$g == "c"))
}

analyze_block_20 <- function(d) {
    list(mean_x2_given_g_a = mean(d$x2[d$g == "a"]), 
         mean_x2_given_g_b = mean(d$x2[d$g == "b"]),
         mean_x2_given_g_c = mean(d$x2[d$g == "c"]))
}

analyze_block_21 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_22 <- function(d) {
    list(sd_x1_given_g_a = sd(d$x1[d$g == "a"]), 
         sd_x1_given_g_b = sd(d$x1[d$g == "b"]),
         sd_x1_given_g_c = sd(d$x1[d$g == "c"]))
}

analyze_block_23 <- function(d) {
    list(sd_y_given_g_a = sd(d$y[d$g == "a"]), 
         sd_y_given_g_b = sd(d$y[d$g == "b"]),
         sd_y_given_g_c = sd(d$y[d$g == "c"]))
}

analyze_block_24 <- function(d) {
    list(correlation_xy_given_g_a = cor(d$x1[d$g == "a"], d$y[d$g == "a"]), 
         correlation_xy_given_g_b = cor(d$x1[d$g == "b"], d$y[d$g == "b"]),
         correlation_xy_given_g_c = cor(d$x1[d$g == "c"], d$y[d$g == "c"]))
}

analyze_block_25 <- function(d) {
    list(count_x1_gt_50 = sum(d$x1 > 50))
}

analyze_block_26 <- function(d) {
    list(count_y_gt_100 = sum(d$y > 100))
}

analyze_block_27 <- function(d) {
    list(mean_x1_given_g_a = mean(d$x1[d$g == "a"]), 
         mean_x1_given_g_b = mean(d$x1[d$g == "b"]),
         mean_x1_given_g_c = mean(d$x1[d$g == "c"]))
}

analyze_block_28 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_29 <- function(d) {
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_30 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_31 <- function(d) {
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_32 <- function(d) {
    list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_33 <- function(d) {
    list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_34 <- function(d) {
    list(count_g_a = sum(d$g == "a"), count_g_b = sum(d$g == "b"), count_g_c = sum(d$g == "c"))
}

analyze_block_35 <- function(d) {
    list(mean_x2_given_g_a = mean(d$x2[d$g == "a"]), 
         mean_x2_given_g_b = mean(d$x2[d$g == "b"]),
         mean_x2_given_g_c = mean(d$x2[d$g == "c"]))
}

analyze_block_36 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_37 <- function(d) {
    list(sd_x1_given_g_a = sd(d$x1[d$g == "a"]), 
         sd_x1_given_g_b = sd(d$x1[d$g == "b"]),
         sd_x1_given_g_c = sd(d$x1[d$g == "c"]))
}

analyze_block_38 <- function(d) {
    list(sd_y_given_g_a = sd(d$y[d$g == "a"]), 
         sd_y_given_g_b = sd(d$y[d$g == "b"]),
         sd_y_given_g_c = sd(d$y[d$g == "c"]))
}

analyze_block_39 <- function(d) {
    list(correlation_xy_given_g_a = cor(d$x1[d$g == "a"], d$y[d$g == "a"]), 
         correlation_xy_given_g_b = cor(d$x1[d$g == "b"], d$y[d$g == "b"]),
         correlation_xy_given_g_c = cor(d$x1[d$g == "c"], d$y[d$g == "c"]))
}

analyze_block_40 <- function(d) {
    list(count_x1_gt_50 = sum(d$x1 > 50))
}

analyze_block_41 <- function(d) {
    list(count_y_gt_100 = sum(d$y > 100))
}

analyze_block_42 <- function(d) {
    list(mean_x1_given_g_a = mean(d$x1[d$g == "a"]), 
         mean_x1_given_g_b = mean(d$x1[d$g == "b"]),
         mean_x1_given_g_c = mean(d$x1[d$g == "c"]))
}

analyze_block_43 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_44 <- function(d) {
    list(count_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_45 <- function(d) {
    list(mean_y_given_g_a = mean(d$y[d$g == "a"]), 
         mean_y_given_g_b = mean(d$y[d$g == "b"]),
         mean_y_given_g_c = mean(d$y[d$g == "c"]))
}

# ---- driver code ----
set.seed(123)  # for reproducibility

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
    analyze_block_45(d)
)

# Print results
print(results)
