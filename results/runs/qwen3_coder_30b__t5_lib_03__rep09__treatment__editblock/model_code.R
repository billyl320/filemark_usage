# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_4 <- function(d) {
  list(mean_x4 = mean(d$x4))
}
analyze_block_5 <- function(d) {
  list(mean_x5 = mean(d$x5))
}
analyze_block_6 <- function(d) {
  list(mean_x6 = mean(d$x6))
}
analyze_block_7 <- function(d) {
  list(mean_x7 = mean(d$x7))
}
analyze_block_8 <- function(d) {
  list(mean_x8 = mean(d$x8))
}
analyze_block_9 <- function(d) {
  list(mean_x9 = mean(d$x9))
}
analyze_block_10 <- function(d) {
  list(mean_x10 = mean(d$x10))
}
analyze_block_11 <- function(d) {
  list(mean_x11 = mean(d$x11))
}
analyze_block_12 <- function(d) {
  list(mean_x12 = mean(d$x12))
}
analyze_block_13 <- function(d) {
  list(mean_x13 = mean(d$x13))
}
analyze_block_14 <- function(d) {
  list(mean_x14 = mean(d$x14))
}
analyze_block_15 <- function(d) {
  list(mean_x15 = mean(d$x15))
}
analyze_block_16 <- function(d) {
  list(mean_x16 = mean(d$x16))
}
analyze_block_17 <- function(d) {
  list(mean_x17 = mean(d$x17))
}
analyze_block_18 <- function(d) {
  list(mean_x18 = mean(d$x18))
}
analyze_block_19 <- function(d) {
  list(mean_x19 = mean(d$x19))
}
analyze_block_20 <- function(d) {
  list(mean_x20 = mean(d$x20))
}
analyze_block_21 <- function(d) {
  list(mean_x21 = mean(d$x21))
}
analyze_block_22 <- function(d) {
  list(mean_x22 = mean(d$x22))
}
analyze_block_23 <- function(d) {
  list(mean_x23 = mean(d$x23))
}
analyze_block_24 <- function(d) {
  list(mean_x24 = mean(d$x24))
}
analyze_block_25 <- function(d) {
  list(mean_x25 = mean(d$x25, na.rm = TRUE))
}
analyze_block_26 <- function(d) {
  list(mean_x26 = mean(d$x26))
}
analyze_block_27 <- function(d) {
  list(mean_x27 = mean(d$x27))
}
analyze_block_28 <- function(d) {
  list(mean_x28 = mean(d$x28))
}
analyze_block_29 <- function(d) {
  list(mean_x29 = mean(d$x29))
}
analyze_block_30 <- function(d) {
  list(mean_x30 = mean(d$x30))
}
analyze_block_31 <- function(d) {
  list(mean_x31 = mean(d$x31))
}
analyze_block_32 <- function(d) {
  list(mean_x32 = mean(d$x32))
}
analyze_block_33 <- function(d) {
  list(mean_x33 = mean(d$x33))
}
analyze_block_34 <- function(d) {
  list(mean_x34 = mean(d$x34))
}
analyze_block_35 <- function(d) {
  list(mean_x35 = mean(d$x35))
}
analyze_block_36 <- function(d) {
  list(mean_x36 = mean(d$x36))
}
analyze_block_37 <- function(d) {
  list(mean_x37 = mean(d$x37))
}
analyze_block_38 <- function(d) {
  list(count_x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_39 <- function(d) {
  list(mean_x39 = mean(d$x39))
}
analyze_block_40 <- function(d) {
  list(mean_x40 = mean(d$x40))
}
analyze_block_41 <- function(d) {
  list(mean_x41 = mean(d$x41))
}
analyze_block_42 <- function(d) {
  list(mean_x42 = mean(d$x42))
}
analyze_block_43 <- function(d) {
  list(count_x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_44 <- function(d) {
  list(mean_x44 = mean(d$x44))
}
analyze_block_45 <- function(d) {
  list(mean_x45 = mean(d$x45, na.rm = TRUE))
}
analyze_block_46 <- function(d) {
  list(mean_x46 = mean(d$x46))
}
analyze_block_47 <- function(d) {
  list(mean_x47 = mean(d$x47))
}
analyze_block_48 <- function(d) {
  list(count_x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_49 <- function(d) {
  list(mean_x49 = mean(d$x49))
}
analyze_block_50 <- function(d) {
  list(mean_x50 = mean(d$x50, na.rm = TRUE))
}
analyze_block_51 <- function(d) {
  list(mean_x51 = mean(d$x51))
}
analyze_block_52 <- function(d) {
  list(mean_x52 = mean(d$x52))
}
analyze_block_53 <- function(d) {
  list(count_x1_gt_1 = sum(d$x1 > 1))
}
analyze_block_54 <- function(d) {
  list(mean_x54 = mean(d$x54))
}
analyze_block_55 <- function(d) {
  list(mean_x55 = mean(d$x55, na.rm = TRUE))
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
