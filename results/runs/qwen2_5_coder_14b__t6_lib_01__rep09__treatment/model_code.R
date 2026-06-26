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
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
    list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
    list(count_gA = sum(d$g == "A"), count_gB = sum(d$g == "B"))
}

analyze_block_4 <- function(d) {
    list(mean_y_given_A = mean(d$y[d$g == "A"]), mean_y_given_B = mean(d$y[d$g == "B"]))
}

analyze_block_5 <- function(d) {
    list(sd_y_given_A = sd(d$y[d$g == "A"]), sd_y_given_B = sd(d$y[d$g == "B"]))
}

analyze_block_6 <- function(d) {
    list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_7 <- function(d) {
    list(lm_coeff = coef(lm(y ~ x1 + x2, data = d)))
}

analyze_block_8 <- function(d) {
    list(residuals = residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_9 <- function(d) {
    list(predicted_values = predict(lm(y ~ x1 + x2, data = d)))
}

analyze_block_10 <- function(d) {
    list(r_squared = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}

analyze_block_11 <- function(d) {
    list(adj_r_squared = summary(lm(y ~ x1 + x2, data = d))$adj.r.squared)
}

analyze_block_12 <- function(d) {
    list(f_statistic = summary(lm(y ~ x1 + x2, data = d))$fstatistic[1])
}

analyze_block_13 <- function(d) {
    list(p_value = summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 4])
}

analyze_block_14 <- function(d) {
    list(coef_x1 = coef(lm(y ~ x1 + x2, data = d))[2])
}

analyze_block_15 <- function(d) {
    list(coef_x2 = coef(lm(y ~ x1 + x2, data = d))[3])
}

analyze_block_16 <- function(d) {
    list(intercept = coef(lm(y ~ x1 + x2, data = d))[1])
}

analyze_block_17 <- function(d) {
    list(residual_std_error = summary(lm(y ~ x1 + x2, data = d))$sigma)
}

analyze_block_18 <- function(d) {
    list(df_residuals = df.residual(lm(y ~ x1 + x2, data = d)))
}

analyze_block_19 <- function(d) {
    list(df_total = nrow(d) - 1)
}

analyze_block_20 <- function(d) {
    list(df_model = length(coef(lm(y ~ x1 + x2, data = d))) - 1)
}

analyze_block_21 <- function(d) {
    list(mean_x1_given_A = mean(d$x1[d$g == "A"]), mean_x1_given_B = mean(d$x1[d$g == "B"]))
}

analyze_block_22 <- function(d) {
    list(mean_x2_given_A = mean(d$x2[d$g == "A"]), mean_x2_given_B = mean(d$x2[d$g == "B"]))
}

analyze_block_23 <- function(d) {
    list(sd_x1_given_A = sd(d$x1[d$g == "A"]), sd_x1_given_B = sd(d$x1[d$g == "B"]))
}

analyze_block_24 <- function(d) {
    list(sd_x2_given_A = sd(d$x2[d$g == "A"]), sd_x2_given_B = sd(d$x2[d$g == "B"]))
}

analyze_block_25 <- function(d) {
    list(cor_x1_x2_given_A = cor(d$x1[d$g == "A"], d$x2[d$g == "A"])), 
         cor_x1_x2_given_B = cor(d$x1[d$g == "B"], d$x2[d$g == "B"]))
}

analyze_block_26 <- function(d) {
    list(lm_coeff_given_A = coef(lm(y ~ x1 + x2, data = d[d$g == "A", ])),
         lm_coeff_given_B = coef(lm(y ~ x1 + x2, data = d[d$g == "B", ])))
}

analyze_block_27 <- function(d) {
    list(residuals_given_A = residuals(lm(y ~ x1 + x2, data = d[d$g == "A", ])),
         residuals_given_B = residuals(lm(y ~ x1 + x2, data = d[d$g == "B", ])))
}

analyze_block_28 <- function(d) {
    list(predicted_values_given_A = predict(lm(y ~ x1 + x2, data = d[d$g == "A", ])),
         predicted_values_given_B = predict(lm(y ~ x1 + x2, data = d[d$g == "B", ])))
}

analyze_block_29 <- function(d) {
    list(r_squared_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$r.squared,
         r_squared_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$r.squared)
}

analyze_block_30 <- function(d) {
    list(adj_r_squared_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$adj.r.squared,
         adj_r_squared_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$adj.r.squared)
}

analyze_block_31 <- function(d) {
    list(f_statistic_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$fstatistic[1],
         f_statistic_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$fstatistic[1])
}

analyze_block_32 <- function(d) {
    list(p_value_x1_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$coefficients[2, 4],
         p_value_x1_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$coefficients[2, 4])
}

analyze_block_33 <- function(d) {
    list(p_value_x2_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$coefficients[3, 4],
         p_value_x2_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$coefficients[3, 4])
}

analyze_block_34 <- function(d) {
    list(coef_x1_given_A = coef(lm(y ~ x1 + x2, data = d[d$g == "A", ]))[2],
         coef_x1_given_B = coef(lm(y ~ x1 + x2, data = d[d$g == "B", ]))[2])
}

analyze_block_35 <- function(d) {
    list(coef_x2_given_A = coef(lm(y ~ x1 + x2, data = d[d$g == "A", ]))[3],
         coef_x2_given_B = coef(lm(y ~ x1 + x2, data = d[d$g == "B", ]))[3])
}

analyze_block_36 <- function(d) {
    list(intercept_given_A = coef(lm(y ~ x1 + x2, data = d[d$g == "A", ]))[1],
         intercept_given_B = coef(lm(y ~ x1 + x2, data = d[d$g == "B", ]))[1])
}

analyze_block_37 <- function(d) {
    list(residual_std_error_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$sigma,
         residual_std_error_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$sigma)
}

analyze_block_38 <- function(d) {
    list(df_residuals_given_A = df.residual(lm(y ~ x1 + x2, data = d[d$g == "A", ])),
         df_residuals_given_B = df.residual(lm(y ~ x1 + x2, data = d[d$g == "B", ])))
}

analyze_block_39 <- function(d) {
    list(df_total_given_A = nrow(d[d$g == "A", ]) - 1,
         df_total_given_B = nrow(d[d$g == "B", ]) - 1)
}

analyze_block_40 <- function(d) {
    list(df_model_given_A = length(coef(lm(y ~ x1 + x2, data = d[d$g == "A", ]))) - 1,
         df_model_given_B = length(coef(lm(y ~ x1 + x2, data = d[d$g == "B", ]))) - 1)
}

analyze_block_41 <- function(d) {
    list(mean_x1_given_A = mean(d$x1[d$g == "A"]), mean_x1_given_B = mean(d$x1[d$g == "B"]))
}

analyze_block_42 <- function(d) {
    list(mean_x2_given_A = mean(d$x2[d$g == "A"]), mean_x2_given_B = mean(d$x2[d$g == "B"]))
}

analyze_block_43 <- function(d) {
    list(sd_x1_given_A = sd(d$x1[d$g == "A"]), sd_x1_given_B = sd(d$x1[d$g == "B"]))
}

analyze_block_44 <- function(d) {
    list(sd_x2_given_A = sd(d$x2[d$g == "A"]), sd_x2_given_B = sd(d$x2[d$g == "B"]))
}

analyze_block_45 <- function(d) {
    list(cor_x1_x2_given_A = cor(d$x1[d$g == "A"], d$x2[d$g == "A"])), 
         cor_x1_x2_given_B = cor(d$x1[d$g == "B"], d$x2[d$g == "B"]))
}

analyze_block_46 <- function(d) {
    list(lm_coeff_given_A = coef(lm(y ~ x1 + x2, data = d[d$g == "A", ])),
         lm_coeff_given_B = coef(lm(y ~ x1 + x2, data = d[d$g == "B", ])))
}

analyze_block_47 <- function(d) {
    list(residuals_given_A = residuals(lm(y ~ x1 + x2, data = d[d$g == "A", ])),
         residuals_given_B = residuals(lm(y ~ x1 + x2, data = d[d$g == "B", ])))
}

analyze_block_48 <- function(d) {
    list(predicted_values_given_A = predict(lm(y ~ x1 + x2, data = d[d$g == "A", ])),
         predicted_values_given_B = predict(lm(y ~ x1 + x2, data = d[d$g == "B", ])))
}

analyze_block_49 <- function(d) {
    list(r_squared_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$r.squared,
         r_squared_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$r.squared)
}

analyze_block_50 <- function(d) {
    list(adj_r_squared_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$adj.r.squared,
         adj_r_squared_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$adj.r.squared)
}

analyze_block_51 <- function(d) {
    list(f_statistic_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$fstatistic[1],
         f_statistic_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$fstatistic[1])
}

analyze_block_52 <- function(d) {
    list(p_value_x1_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$coefficients[2, 4],
         p_value_x1_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$coefficients[2, 4])
}

analyze_block_53 <- function(d) {
    list(p_value_x2_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$coefficients[3, 4],
         p_value_x2_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$coefficients[3, 4])
}

analyze_block_54 <- function(d) {
    list(coef_x1_given_A = coef(lm(y ~ x1 + x2, data = d[d$g == "A", ]))[2],
         coef_x1_given_B = coef(lm(y ~ x1 + x2, data = d[d$g == "B", ]))[2])
}

analyze_block_55 <- function(d) {
    list(coef_x2_given_A = coef(lm(y ~ x1 + x2, data = d[d$g == "A", ]))[3],
         coef_x2_given_B = coef(lm(y ~ x1 + x2, data = d[d$g == "B", ]))[3])
}

analyze_block_56 <- function(d) {
    list(intercept_given_A = coef(lm(y ~ x1 + x2, data = d[d$g == "A", ]))[1],
         intercept_given_B = coef(lm(y ~ x1 + x2, data = d[d$g == "B", ]))[1])
}

analyze_block_57 <- function(d) {
    list(residual_std_error_given_A = summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))$sigma,
         residual_std_error_given_B = summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))$sigma)
}

analyze_block_58 <- function(d) {
    list(df_residuals_given_A = df.residual(lm(y ~ x1 + x2, data = d[d$g == "A", ])),
         df_residuals_given_B = df.residual(lm(y ~ x1 + x2, data = d[d$g == "B", ])))
}

analyze_block_59 <- function(d) {
    list(df_total_given_A = nrow(d[d$g == "A", ]) - 1,
         df_total_given_B = nrow(d[d$g == "B", ]) - 1)
}

analyze_block_60 <- function(d) {
    list(df_model_given_A = length(coef(lm(y ~ x1 + x2, data = d[d$g == "A", ]))) - 1,
         df_model_given_B = length(coef(lm(y ~ x1 + x2, data = d[d$g == "B", ]))) - 1)
}

# ---- driver code ----
d <- make_data()

results <- list(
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
    block_35 = analyze_block_35(d),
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
    block_48 = analyze_block_48(d),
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
print(results)
