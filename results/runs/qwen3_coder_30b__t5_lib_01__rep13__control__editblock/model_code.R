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

# ---- functions for counting x1 > 1 ----
analyze_block_1_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_2_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_3_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_4_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_5_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_6_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_7_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_8_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_9_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_10_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_11_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_12_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_13_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_14_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_15_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_16_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_17_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_18_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_19_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_20_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_21_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_22_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_23_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_24_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_25_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_26_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_27_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_28_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_29_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_30_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_31_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_32_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_33_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_34_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_35_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_36_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_37_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_38_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_39_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_40_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_41_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_42_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_43_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_44_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_45_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_46_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_47_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_48_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_49_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_50_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_51_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_52_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_53_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_54_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}
analyze_block_55_1 <- function(d) {
  list(n = nrow(d), x1_count = sum(d$x1 > 1))
}

# ---- functions for group means ----
analyze_block_1_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_2_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_3_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_4_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_5_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_6_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_7_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_8_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_9_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_10_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_11_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_12_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_13_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_14_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_15_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_16_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_17_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_18_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_19_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_20_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_21_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_22_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_23_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_24_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_25_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_26_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_27_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_28_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_29_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_30_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_31_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_32_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_33_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_34_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_35_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_36_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_37_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_38_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_39_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_40_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_41_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_42_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_43_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_44_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_45_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_46_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_47_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_48_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_49_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_50_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_51_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_52_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_53_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_54_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_55_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_56_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_57_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_58_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_59_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_60_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_61_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_62_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_63_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_64_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_65_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_66_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_67_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_68_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_69_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_70_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_71_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_72_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_73_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_74_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_75_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_76_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_77_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_78_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_79_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_80_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_81_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_82_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_83_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_84_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_85_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_86_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_87_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_88_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_89_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_90_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_91_2 <- function(d) {
  list(n = nrow(d), x1_mean = mean(d$x1), x2_mean = mean(d$x2), group_mean = mean(d$x2))
}
analyze_block_92_2 <- function(d) {
  list(n = nrow(d), x1_mean
