# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- rnorm(n, mean = 30, sd = 5)
    g <- sample(c("A", "B"), n, replace = TRUE)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
    data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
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
    list(min_x1 = min(d$x1), max_x1 = max(d$x1))
}

analyze_block_5 <- function(d) {
    list(sum_x1 = sum(d$x1))
}

analyze_block_6 <- function(d) {
    list(prod_x1 = prod(d$x1))
}

analyze_block_7 <- function(d) {
    list(length_x1 = length(d$x1))
}

analyze_block_8 <- function(d) {
    list(n_distinct_x1 = length(unique(d$x1)))
}

analyze_block_9 <- function(d) {
    list(summary_x1 = summary(d$x1))
}

analyze_block_10 <- function(d) {
    list(cor_xy = cor(d$x1, d$y))
}

analyze_block_11 <- function(d) {
    list(cov_xy = cov(d$x1, d$y))
}

analyze_block_12 <- function(d) {
    list(mean_gA = mean(d$y[d$g == "A"]), mean_gB = mean(d$y[d$g == "B"]))
}

analyze_block_13 <- function(d) {
    list(sd_gA = sd(d$y[d$g == "A"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_14 <- function(d) {
    list(var_gA = var(d$y[d$g == "A"]), var_gB = var(d$y[d$g == "B"]))
}

analyze_block_15 <- function(d) {
    list(range_gA = range(d$y[d$g == "A"]), range_gB = range(d$y[d$g == "B"]))
}

analyze_block_16 <- function(d) {
    list(min_gA = min(d$y[d$g == "A"]), max_gA = max(d$y[d$g == "A"]),
         min_gB = min(d$y[d$g == "B"]), max_gB = max(d$y[d$g == "B"]))
}

analyze_block_17 <- function(d) {
    list(sum_gA = sum(d$y[d$g == "A"]), sum_gB = sum(d$y[d$g == "B"]))
}

analyze_block_18 <- function(d) {
    list(prod_gA = prod(d$y[d$g == "A"]), prod_gB = prod(d$y[d$g == "B"]))
}

analyze_block_19 <- function(d) {
    list(length_gA = length(d$y[d$g == "A"]), length_gB = length(d$y[d$g == "B"]))
}

analyze_block_20 <- function(d) {
    list(n_distinct_gA = length(unique(d$y[d$g == "A"])), n_distinct_gB = length(unique(d$y[d$g == "B"])))
}

analyze_block_21 <- function(d) {
    list(summary_gA = summary(d$y[d$g == "A"]), summary_gB = summary(d$y[d$g == "B"]))
}

analyze_block_22 <- function(d) {
    list(cor_x1y_gA = cor(d$x1[d$g == "A"], d$y[d$g == "A"]),
         cor_x1y_gB = cor(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_23 <- function(d) {
    list(cov_x1y_gA = cov(d$x1[d$g == "A"], d$y[d$g == "A"]),
         cov_x1y_gB = cov(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_24 <- function(d) {
    list(mean_x2 = mean(d$x2), median_x2 = median(d$x2))
}

analyze_block_25 <- function(d) {
    list(sd_x2 = sd(d$x2), var_x2 = var(d$x2))
}

analyze_block_26 <- function(d) {
    list(range_x2 = range(d$x2))
}

analyze_block_27 <- function(d) {
    list(min_x2 = min(d$x2), max_x2 = max(d$x2))
}

analyze_block_28 <- function(d) {
    list(sum_x2 = sum(d$x2))
}

analyze_block_29 <- function(d) {
    list(prod_x2 = prod(d$x2))
}

analyze_block_30 <- function(d) {
    list(length_x2 = length(d$x2))
}

analyze_block_31 <- function(d) {
    list(n_distinct_x2 = length(unique(d$x2)))
}

analyze_block_32 <- function(d) {
    list(summary_x2 = summary(d$x2))
}

analyze_block_33 <- function(d) {
    list(cor_xy_gA = cor(d$x2[d$g == "A"], d$y[d$g == "A"]),
         cor_xy_gB = cor(d$x2[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_34 <- function(d) {
    list(cov_xy_gA = cov(d$x2[d$g == "A"], d$y[d$g == "A"]),
         cov_xy_gB = cov(d$x2[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_35 <- function(d) {
    list(cnt_x1_gt_1 = sum(d$x1 > 1))  # Updated
}

analyze_block_36 <- function(d) {
    list(mean_gA = mean(d$y[d$g == "A"]), mean_gB = mean(d$y[d$g == "B"]))
}

analyze_block_37 <- function(d) {
    list(sd_gA = sd(d$y[d$g == "A"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_38 <- function(d) {
    list(var_gA = var(d$y[d$g == "A"]), var_gB = var(d$y[d$g == "B"]))
}

analyze_block_39 <- function(d) {
    list(range_gA = range(d$y[d$g == "A"]), range_gB = range(d$y[d$g == "B"]))
}

analyze_block_40 <- function(d) {
    list(min_gA = min(d$y[d$g == "A"]), max_gA = max(d$y[d$g == "A"]),
         min_gB = min(d$y[d$g == "B"]), max_gB = max(d$y[d$g == "B"]))
}

analyze_block_41 <- function(d) {
    list(sum_gA = sum(d$y[d$g == "A"]), sum_gB = sum(d$y[d$g == "B"]))
}

analyze_block_42 <- function(d) {
    list(prod_gA = prod(d$y[d$g == "A"]), prod_gB = prod(d$y[d$g == "B"]))
}

analyze_block_43 <- function(d) {
    list(length_gA = length(d$y[d$g == "A"]), length_gB = length(d$y[d$g == "B"]))
}

analyze_block_44 <- function(d) {
    list(n_distinct_gA = length(unique(d$y[d$g == "A"])), n_distinct_gB = length(unique(d$y[d$g == "B"])))
}

analyze_block_45 <- function(d) {
    list(summary_gA = summary(d$y[d$g == "A"]), summary_gB = summary(d$y[d$g == "B"]))
}

analyze_block_46 <- function(d) {
    list(cor_x1y_gA = cor(d$x1[d$g == "A"], d$y[d$g == "A"]),
         cor_x1y_gB = cor(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_47 <- function(d) {
    list(cov_x1y_gA = cov(d$x1[d$g == "A"], d$y[d$g == "A"]),
         cov_x1y_gB = cov(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_48 <- function(d) {
    list(mean_gA = mean(d$y[d$g == "A"]), mean_gB = mean(d$y[d$g == "B"]))  # Updated
}

analyze_block_49 <- function(d) {
    list(sd_gA = sd(d$y[d$g == "A"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_50 <- function(d) {
    list(var_gA = var(d$y[d$g == "A"]), var_gB = var(d$y[d$g == "B"]))
}

analyze_block_51 <- function(d) {
    list(range_gA = range(d$y[d$g == "A"]), range_gB = range(d$y[d$g == "B"]))
}

analyze_block_52 <- function(d) {
    list(min_gA = min(d$y[d$g == "A"]), max_gA = max(d$y[d$g == "A"]),
         min_gB = min(d$y[d$g == "B"]), max_gB = max(d$y[d$g == "B"]))
}

analyze_block_53 <- function(d) {
    list(sum_gA = sum(d$y[d$g == "A"]), sum_gB = sum(d$y[d$g == "B"]))
}

analyze_block_54 <- function(d) {
    list(prod_gA = prod(d$y[d$g == "A"]), prod_gB = prod(d$y[d$g == "B"]))
}

analyze_block_55 <- function(d) {
    list(length_gA = length(d$y[d$g == "A"]), length_gB = length(d$y[d$g == "B"]))
}

analyze_block_56 <- function(d) {
    list(n_distinct_gA = length(unique(d$y[d$g == "A"])), n_distinct_gB = length(unique(d$y[d$g == "B"])))
}

analyze_block_57 <- function(d) {
    list(summary_gA = summary(d$y[d$g == "A"]), summary_gB = summary(d$y[d$g == "B"]))
}

analyze_block_58 <- function(d) {
    list(cor_x1y_gA = cor(d$x1[d$g == "A"], d$y[d$g == "A"]),
         cor_x1y_gB = cor(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_59 <- function(d) {
    list(cov_x1y_gA = cov(d$x1[d$g == "A"], d$y[d$g == "A"]),
         cov_x1y_gB = cov(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_60 <- function(d) {
    list(mean_y = mean(d$y), median_y = median(d$y))
}

analyze_block_61 <- function(d) {
    list(sd_y = sd(d$y), var_y = var(d$y))
}

analyze_block_62 <- function(d) {
    list(range_y = range(d$y))
}

analyze_block_63 <- function(d) {
    list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_64 <- function(d) {
    list(sum_y = sum(d$y))
}

analyze_block_65 <- function(d) {
    list(prod_y = prod(d$y))
}

analyze_block_66 <- function(d) {
    list(length_y = length(d$y))
}

analyze_block_67 <- function(d) {
    list(n_distinct_y = length(unique(d$y)))
}

analyze_block_68 <- function(d) {
    list(summary_y = summary(d$y))
}

analyze_block_69 <- function(d) {
    list(cor_xy_gA = cor(d$x1[d$g == "A"], d$y[d$g == "A"]),
         cor_xy_gB = cor(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_70 <- function(d) {
    list(cov_xy_gA = cov(d$x1[d$g == "A"], d$y[d$g == "A"]),
         cov_xy_gB = cov(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_71 <- function(d) {
    list(mdl = lm(y ~ x1 + x2, data = d))  # Updated
}

analyze_block_72 <- function(d) {
    list(coef_mdl = coef(lm(y ~ x1 + x2, data = d)))
}

analyze_block_73 <- function(d) {
    list(summary_mdl = summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_74 <- function(d) {
    list(anova_mdl = anova(lm(y ~ x1 + x2, data = d)))
}

analyze_block_75 <- function(d) {
    list(predict_mdl = predict(lm(y ~ x1 + x2, data = d)))
}

analyze_block_76 <- function(d) {
    list(residuals_mdl = residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_77 <- function(d) {
    list(r_squared = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}

analyze_block_78 <- function(d) {
    list(adj_r_squared = summary(lm(y ~ x1 + x2, data = d))$adj.r.squared)
}

analyze_block_79 <- function(d) {
    list(sd_residuals = sd(residuals(lm(y ~ x1 + x2, data = d))),  # Updated
         mean_residuals = mean(residuals(lm(y ~ x1 + x2, data = d))))
}

analyze_block_80 <- function(d) {
    list(cor_x1x2 = cor(d$x1, d$x2))
}

analyze_block_81 <- function(d) {
    list(cov_x1x2 = cov(d$x1, d$x2))
}

analyze_block_82 <- function(d) {
    list(mean_gA = mean(d$y[d$g == "A"]), mean_gB = mean(d$y[d$g == "B"]))
}

analyze_block_83 <- function(d) {
    list(sd_gA = sd(d$y[d$g == "A"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_84 <- function(d) {
    list(var_gA = var(d$y[d$g == "A"]), var_gB = var(d$y[d$g == "B"]))
}

analyze_block_85 <- function(d) {
    list(range_gA = range(d$y[d$g == "A"]), range_gB = range(d$y[d$g == "B"]))
}

analyze_block_86 <- function(d) {
    list(min_gA = min(d$y[d$g == "A"]), max_gA = max(d$y[d$g == "A"]),
         min_gB = min(d$y[d$g == "B"]), max_gB = max(d$y[d$g == "B"]))
}

analyze_block_87 <- function(d) {
    list(mean_x3 = mean(d$x1, na.rm = TRUE), median_x3 = median(d$x1, na.rm = TRUE))  # Updated
}

# ---- driver code ----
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
    analyze_block_50(d),
    analyze_block_51(d),
    analyze_block_52(d),
    analyze_block_53(d),
    analyze_block_54(d),
    analyze_block_55(d),
    analyze_block_56(d),
    analyze_block_57(d),
    analyze_block_58(d),
    analyze_block_59(d),
    analyze_block_60(d),
    analyze_block_61(d),
    analyze_block_62(d),
    analyze_block_63(d),
    analyze_block_64(d),
    analyze_block_65(d),
    analyze_block_66(d),
    analyze_block_67(d),
    analyze_block_68(d),
    analyze_block_69(d),
    analyze_block_70(d),
    analyze_block_71(d),
    analyze_block_72(d),
    analyze_block_73(d),
    analyze_block_74(d),
    analyze_block_75(d),
    analyze_block_76(d),
    analyze_block_77(d),
    analyze_block_78(d),
    analyze_block_79(d),
    analyze_block_80(d),
    analyze_block_81(d),
    analyze_block_82(d),
    analyze_block_83(d),
    analyze_block_84(d),
    analyze_block_85(d),
    analyze_block_86(d),
    analyze_block_87(d)
)

# Print results
print(res)
