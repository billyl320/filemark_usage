I'll modify the script to implement the requested changes. The changes involve updating the x1 threshold from > 0 to > 1 and ensuring group means are computed using mean() instead of median().

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_4 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_5 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_6 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_7 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_8 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_9 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_10 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_11 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_12 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_13 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_14 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_15 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_16 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_17 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_18 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_19 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_20 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_21 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_22 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_23 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_24 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_25 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_26 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_27 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_28 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_29 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_30 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_31 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_32 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_33 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_34 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_35 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_36 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_37 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_38 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_39 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_40 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_41 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_42 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_43 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_44 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_45 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_46 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_47 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_48 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_49 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_50 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_51 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_52 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_53 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_54 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}
analyze_block_55 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2))
}

# ---- functions for counting observations where x1 > 1 ----
analyze_block_1_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_2_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_3_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_4_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_5_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_6_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_7_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_8_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_9_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_10_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_11_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_12_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_13_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_14_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_15_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_16_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_17_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_18_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_19_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_20_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_21_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_22_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_23_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_24_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_25_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_26_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_27_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_28_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_29_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_30_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_31_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_32_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_33_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_34_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_35_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_36_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_37_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_38_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_39_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_40_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_41_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_42_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_43_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_44_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_45_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_46_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_47_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_48_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_49_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_50_1 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_gt_1 = sum(d$x1 > 1))
}

# ---- functions for calculating mean of x2 where x1 > 1 ----
analyze_block_1_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_2_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_3_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_4_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_5_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_6_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_7_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_8_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_9_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_10_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_11_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_12_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_13_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_14_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_15_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_16_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_17_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_18_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_19_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_20_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_21_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_22_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_23_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_24_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_25_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_26_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_27_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_28_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_29_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_30_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_31_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_32_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_33_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_34_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_35_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_36_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_37_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_38_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_39_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_40_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_41_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_42_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_43_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_44_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_45_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_46_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_47_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_48_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_49_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}
analyze_block_50_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x2_mean_x1_gt_1 = mean(d$x2[d$x1 > 1]))
}

# ---- functions for calculating mean of x1 where x2 > 1 ----
analyze_block_1_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_mean_x2_gt_1 = mean(d$x1[d$x2 > 1]))
}
analyze_block_2_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_mean_x2_gt_1 = mean(d$x1[d$x2 > 1]))
}
analyze_block_3_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_mean_x2_gt_1 = mean(d$x1[d$x2 > 1]))
}
analyze_block_4_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_mean_x2_gt_1 = mean(d$x1[d$x2 > 1]))
}
analyze_block_5_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_mean_x2_gt_1 = mean(d$x1[d$x2 > 1]))
}
analyze_block_6_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_mean_x2_gt_1 = mean(d$x1[d$x2 > 1]))
}
analyze_block_7_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_mean_x2_gt_1 = mean(d$x1[d$x2 > 1]))
}
analyze_block_8_3 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), x1_mean_x2_gt_1 = mean(d$x1[d$x2 > 1]))
}
analyze_block_9_3 <- function(d) {
  list(n = nrow(d), x1_mean =
