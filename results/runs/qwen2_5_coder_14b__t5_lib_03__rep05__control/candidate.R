# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function(n = 50, seed = 42) {
    set.seed(seed)
    x1 <- rnorm(n, mean = 10, sd = 3)
    x2 <- runif(n, min = 0, max = 20)
    x3 <- sample(c(NA, rnorm(n, mean = 5, sd = 2)), size = n, 
        replace = TRUE)
    g <- factor(sample(letters[1:3], size = n, replace = TRUE))
    y <- 2 * x1 + 3 * x2 - 4 * ifelse(!is.na(x3), x3, 0) + rnorm(n, 
        sd = 5)
    data.frame(x1, x2, x3, g, y)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    mean_x1 <- mean(d$x1)
    return(mean_x1)
}

analyze_block_2 <- function(d) {
    sd_x2 <- sd(d$x2)
    return(sd_x2)
}

analyze_block_3 <- function(d) {
    median_y <- median(d$y)
    return(median_y)
}

analyze_block_4 <- function(d) {
    range_g <- range(d$g)
    return(range_g)
}

analyze_block_5 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    return(cor_xy)
}

analyze_block_6 <- function(d) {
    sum_x2 <- sum(d$x2)
    return(sum_x2)
}

analyze_block_7 <- function(d) {
    min_y <- min(d$y)
    return(min_y)
}

analyze_block_8 <- function(d) {
    max_g <- max(d$g)
    return(max_g)
}

analyze_block_9 <- function(d) {
    var_x1 <- var(d$x1)
    return(var_x1)
}

analyze_block_10 <- function(d) {
    quantile_y <- quantile(d$y, probs = 0.75)
    return(quantile_y)
}

analyze_block_11 <- function(d) {
    diff_x2 <- diff(sort(d$x2))
    return(diff_x2)
}

analyze_block_12 <- function(d) {
    sd_g <- sd(as.numeric(d$g))
    return(sd_g)
}

analyze_block_13 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_14 <- function(d) {
    median_x3 <- median(d$x3, na.rm = TRUE)
    return(median_x3)
}

analyze_block_15 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_16 <- function(d) {
    gm_y <- exp(mean(log(d$y)))
    return(gm_y)
}

analyze_block_17 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

analyze_block_18 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

analyze_block_19 <- function(d) {
    var_y <- var(d$y)
    return(var_y)
}

analyze_block_20 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_21 <- function(d) {
    range_x2 <- range(d$x2)
    return(range_x2)
}

analyze_block_22 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

analyze_block_23 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

analyze_block_24 <- function(d) {
    quantile_x3 <- quantile(d$x3, probs = 0.5, na.rm = TRUE)
    return(quantile_x3)
}

analyze_block_25 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_26 <- function(d) {
    range_g <- range(d$g)
    return(range_g)
}

analyze_block_27 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

analyze_block_28 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

analyze_block_29 <- function(d) {
    var_y <- var(d$y)
    return(var_y)
}

analyze_block_30 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_31 <- function(d) {
    range_x2 <- range(d$x2)
    return(range_x2)
}

analyze_block_32 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

analyze_block_33 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

analyze_block_34 <- function(d) {
    quantile_x3 <- quantile(d$x3, probs = 0.5, na.rm = TRUE)
    return(quantile_x3)
}

analyze_block_35 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_36 <- function(d) {
    range_g <- range(d$g)
    return(range_g)
}

analyze_block_37 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

analyze_block_38 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

analyze_block_39 <- function(d) {
    var_y <- var(d$y)
    return(var_y)
}

analyze_block_40 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_41 <- function(d) {
    range_x2 <- range(d$x2)
    return(range_x2)
}

analyze_block_42 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

analyze_block_43 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

analyze_block_44 <- function(d) {
    quantile_x3 <- quantile(d$x3, probs = 0.5, na.rm = TRUE)
    return(quantile_x3)
}

analyze_block_45 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_46 <- function(d) {
    range_g <- range(d$g)
    return(range_g)
}

analyze_block_47 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

analyze_block_48 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

analyze_block_49 <- function(d) {
    var_y <- var(d$y)
    return(var_y)
}

analyze_block_50 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}

analyze_block_51 <- function(d) {
    range_x2 <- range(d$x2)
    return(range_x2)
}

analyze_block_52 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

analyze_block_53 <- function(d) {
    cnt_x1_gt_1 <- sum(d$x1 > 1)
    return(cnt_x1_gt_1)
}

analyze_block_54 <- function(d) {
    quantile_x3 <- quantile(d$x3, probs = 0.5, na.rm = TRUE)
    return(quantile_x3)
}

analyze_block_55 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(mean_x3)
}


# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
