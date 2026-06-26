# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    x3 <- rnorm(n)
    x4 <- rnorm(n)
    x5 <- rnorm(n)
    x6 <- rnorm(n)
    x7 <- rnorm(n)
    x8 <- rnorm(n)
    x9 <- rnorm(n)
    x10 <- rnorm(n)
    x11 <- rnorm(n)
    x12 <- rnorm(n)
    x13 <- rnorm(n)
    x14 <- rnorm(n)
    x15 <- rnorm(n)
    x16 <- rnorm(n)
    x17 <- rnorm(n)
    x18 <- rnorm(n)
    x19 <- rnorm(n)
    x20 <- rnorm(n)
    x21 <- rnorm(n)
    x22 <- rnorm(n)
    x23 <- rnorm(n)
    x24 <- rnorm(n)
    x26 <- rnorm(n)
    x27 <- rnorm(n)
    x28 <- rnorm(n)
    x29 <- rnorm(n)
    x31 <- rnorm(n)
    x32 <- rnorm(n)
    x33 <- rnorm(n)
    x34 <- rnorm(n)
    x36 <- rnorm(n)
    x37 <- rnorm(n)
    x39 <- rnorm(n)
    x41 <- rnorm(n)
    x42 <- rnorm(n)
    x43 <- rnorm(n)
    x44 <- rnorm(n)
    x46 <- rnorm(n)
    x47 <- rnorm(n)
    x48 <- rnorm(n)
    x49 <- rnorm(n)
    x51 <- rnorm(n)
    x52 <- rnorm(n)
    x54 <- rnorm(n)
    df <- data.frame(x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, 
        x11, x12, x13, x14, x15, x16, x17, x18, x19, x20, x21, 
        x22, x23, x24, x26, x27, x28, x29, x31, x32, x33, x34, 
        x36, x37, x39, x41, x42, x43, x44, x46, x47, x48, x49, 
        x51, x52, x54)
    return(df)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    return(sum(d$x1))
}

analyze_block_2 <- function(d) {
    return(sum(d$x2))
}

analyze_block_3 <- function(d) {
    return(sum(d$x3))
}

analyze_block_4 <- function(d) {
    return(sum(d$x4))
}

analyze_block_5 <- function(d) {
    return(sum(d$x5))
}

analyze_block_6 <- function(d) {
    return(sum(d$x6))
}

analyze_block_7 <- function(d) {
    return(sum(d$x7))
}

analyze_block_8 <- function(d) {
    return(sum(d$x8))
}

analyze_block_9 <- function(d) {
    return(sum(d$x9))
}

analyze_block_10 <- function(d) {
    return(sum(d$x10))
}

analyze_block_11 <- function(d) {
    return(sum(d$x11))
}

analyze_block_12 <- function(d) {
    return(sum(d$x12))
}

analyze_block_13 <- function(d) {
    return(sum(d$x13))
}

analyze_block_14 <- function(d) {
    return(sum(d$x14))
}

analyze_block_15 <- function(d) {
    return(sum(d$x15))
}

analyze_block_16 <- function(d) {
    return(sum(d$x16))
}

analyze_block_17 <- function(d) {
    return(sum(d$x17))
}

analyze_block_18 <- function(d) {
    return(sum(d$x18))
}

analyze_block_19 <- function(d) {
    return(sum(d$x19))
}

analyze_block_20 <- function(d) {
    return(sum(d$x20))
}

analyze_block_21 <- function(d) {
    return(sum(d$x21))
}

analyze_block_22 <- function(d) {
    return(sum(d$x22))
}

analyze_block_23 <- function(d) {
    return(sum(d$x23))
}

analyze_block_24 <- function(d) {
    return(sum(d$x24))
}

analyze_block_25 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_26 <- function(d) {
    return(sum(d$x26))
}

analyze_block_27 <- function(d) {
    return(sum(d$x27))
}

analyze_block_28 <- function(d) {
    return(sum(d$x28))
}

analyze_block_29 <- function(d) {
    return(sum(d$x29))
}

analyze_block_30 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_31 <- function(d) {
    return(sum(d$x31))
}

analyze_block_32 <- function(d) {
    return(sum(d$x32))
}

analyze_block_33 <- function(d) {
    return(sum(d$x33))
}

analyze_block_34 <- function(d) {
    return(sum(d$x34))
}

analyze_block_35 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
    return(sum(d$x36))
}

analyze_block_37 <- function(d) {
    return(sum(d$x37))
}

analyze_block_38 <- function(d) {
    return(sum(d$x1 > 1))
}

analyze_block_39 <- function(d) {
    return(sum(d$x39))
}

analyze_block_40 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_41 <- function(d) {
    return(sum(d$x41))
}

analyze_block_42 <- function(d) {
    return(sum(d$x42))
}

analyze_block_43 <- function(d) {
    return(sum(d$x43))
}

analyze_block_44 <- function(d) {
    return(sum(d$x44))
}

analyze_block_45 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_46 <- function(d) {
    return(sum(d$x46))
}

analyze_block_47 <- function(d) {
    return(sum(d$x47))
}

analyze_block_48 <- function(d) {
    return(sum(d$x48))
}

analyze_block_49 <- function(d) {
    return(sum(d$x49))
}

analyze_block_50 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
}

analyze_block_51 <- function(d) {
    return(sum(d$x51))
}

analyze_block_52 <- function(d) {
    return(sum(d$x52))
}

analyze_block_53 <- function(d) {
    return(sum(d$x1 > 1))
}

analyze_block_54 <- function(d) {
    return(sum(d$x54))
}

analyze_block_55 <- function(d) {
    return(mean(d$x3, na.rm = TRUE))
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
