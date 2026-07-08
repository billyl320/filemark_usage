# ---- functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), p = ncol(d))
}

analyze_block_2 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_3 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_4 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}

analyze_block_5 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_7 <- function(d) {
  list(cor_yx1 = cor(d$y, d$x1))
}

analyze_block_8 <- function(d) {
  list(cor_yx2 = cor(d$y, d$x2))
}

analyze_block_9 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_10 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_11 <- function(d) {
  list(cor_xy_y = cor(d$x1[d$y > 0], d$x2[d$y > 0]))
}

analyze_block_12 <- function(d) {
  list(mean_y_x1 = mean(d$y[d$x1 > 0]), mean_y_x2 = mean(d$y[d$x2 > 0]))
}

analyze_block_13 <- function(d) {
  list(sd_y_x1 = sd(d$y[d$x1 > 0]), sd_y_x2 = sd(d$y[d$x2 > 0]))
}

analyze_block_14 <- function(d) {
  list(cor_yx1_x2 = cor(d$y[d$x1 > 0], d$x2[d$x1 > 0]))
}

analyze_block_15 <- function(d) {
  list(mean_x1_y_pos = mean(d$x1[d$y > 0]), mean_x2_y_pos = mean(d$x2[d$y > 0]))
}

analyze_block_16 <- function(d) {
  list(sd_x1_y_pos = sd(d$x1[d$y > 0]), sd_x2_y_pos = sd(d$x2[d$y > 0]))
}

analyze_block_17 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]))
}

analyze_block_18 <- function(d) {
  list(sd_x1_y_neg = sd(d$x1[d$y < 0]), sd_x2_y_neg = sd(d$x2[d$y < 0]))
}

analyze_block_19 <- function(d) {
  list(mean_y_x1_pos = mean(d$y[d$x1 > 0]), mean_y_x2_pos = mean(d$y[d$x2 > 0]))
}

analyze_block_20 <- function(d) {
  list(sd_y_x1_pos = sd(d$y[d$x1 > 0]), sd_y_x2_pos = sd(d$y[d$x2 > 0]))
}

analyze_block_21 <- function(d) {
  list(cor_yx1_x2_pos = cor(d$y[d$x1 > 0], d$x2[d$x1 > 0]))
}

analyze_block_22 <- function(d) {
  list(mean_x1_y_neg = mean(d$x1[d$y < 0]), mean_x2_y_neg = mean(d$x2[d$y < 0]))
}

analyze_block_23 <- function(d) {
  list(sd_x1_y_neg = sd(d$x1[d$y < 0]), sd_x2_y_neg = sd(d$x2[d$y < 0]))
}

analyze_block_24 <- function(d) {
  list(mean_y_x1_neg = mean(d$y[d$x1 < 0]), mean_y_x2_neg = mean(d$y[d$x2 < 0]))
}

analyze_block_25 <- function(d) {
  list(sd_y_x1_neg = sd(d$y[d$x1 < 0]), sd_y_x2_neg = sd(d$y[d$x2 < 0]))
}

analyze_block_26 <- function(d) {
  list(cor_yx1_x2_neg = cor(d$y[d$x1 < 0], d$x2[d$x1 < 0]))
}

analyze_block_27 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_28 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_29 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_30 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_31 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_32 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_33 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_34 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_35 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_36 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_37 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_38 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_39 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_40 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_41 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_42 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_43 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_44 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_45 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_46 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_47 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_48 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

analyze_block_49 <- function(d) {
  list(mean_x1_y = mean(d$x1[d$y > 0]), mean_x2_y = mean(d$x2[d$y > 0]))
}

analyze_block_50 <- function(d) {
  list(sd_x1_y = sd(d$x1[d$y > 0]), sd_x2_y = sd(d$x2[d$y > 0]))
}

# ---- driver code ----
set.seed(123)
d <- data.frame(x1 = rnorm(100), x2 = rnorm(100), y = rnorm(100))

# ---- run analysis ----
results <- list()
results[[1]] <- analyze_block_1(d)
results[[2]] <- analyze_block_2(d)
results[[3]] <- analyze_block_3(d)
results[[4]] <- analyze_block_4(d)
results[[5]] <- analyze_block_5(d)
results[[6]] <- analyze_block_6(d)
results[[7]] <- analyze_block_7(d)
results[[8]] <- analyze_block_8(d)
results[[9]] <- analyze_block_9(d)
results[[10]] <- analyze_block_10(d)
results[[11]] <- analyze_block_11(d)
results[[12]] <- analyze_block_12(d)
results[[13]] <- analyze_block_13(d)
results[[14]] <- analyze_block_14(d)
results[[15]] <- analyze_block_15(d)
results[[16]] <- analyze_block_16(d)
results[[17]] <- analyze_block_17(d)
results[[18]] <- analyze_block_18(d)
results[[19]] <- analyze_block_19(d)
results[[20]] <- analyze_block_20(d)
results[[21]] <- analyze_block_21(d)
results[[22]] <- analyze_block_22(d)
results[[23]] <- analyze_block_23(d)
results[[24]] <- analyze_block_24(d)
results[[25]] <- analyze_block_25(d)
results[[26]] <- analyze_block_26(d)
results[[27]] <- analyze_block_27(d)
results[[28]] <- analyze_block_28(d)
results[[29]] <- analyze_block_29(d)
results[[30]] <- analyze_block_30(d)
results[[31]] <- analyze_block_31(d)
results[[32]] <- analyze_block_32(d)
results[[33]] <- analyze_block_33(d)
results[[34]] <- analyze_block_34(d)
results[[35]] <- analyze_block_35(d)
results[[36]] <- analyze_block_36(d)
results[[37]] <- analyze_block_37(d)
results[[38]] <- analyze_block_38(d)
results[[39]] <- analyze_block_39(d)
results[[40]] <- analyze_block_40(d)
results[[41]] <- analyze_block_41(d)
results[[42]] <- analyze_block_42(d)
results[[43]] <- analyze_block_43(d)
results[[44]] <- analyze_block_44(d)
results[[45]] <- analyze_block_45(d)
results[[46]] <- analyze_block_46(d)
results[[47]] <- analyze_block_47(d)
results[[48]] <- analyze_block_48(d)
results[[49]] <- analyze_block_49(d)
results[[50]] <- analyze_block_50(d)

# Print results
print(results)
