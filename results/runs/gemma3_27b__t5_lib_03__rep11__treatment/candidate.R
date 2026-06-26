# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    data.frame(x1 = rnorm(100), x2 = rnorm(100), x3 = rnorm(100, 
        mean = 5, sd = 2), x4 = rnorm(100), x5 = rnorm(100), 
        x6 = rnorm(100), x7 = rnorm(100), x8 = rnorm(100), x9 = rnorm(100), 
        x10 = rnorm(100), x11 = rnorm(100), x12 = rnorm(100), 
        x13 = rnorm(100), x14 = rnorm(100), x15 = rnorm(100), 
        x16 = rnorm(100), x17 = rnorm(100), x18 = rnorm(100), 
        x19 = rnorm(100), x20 = rnorm(100), x21 = rnorm(100), 
        x22 = rnorm(100), x23 = rnorm(100), x24 = rnorm(100), 
        x26 = rnorm(100), x27 = rnorm(100), x28 = rnorm(100), 
        x29 = rnorm(100), x30 = rnorm(100), x31 = rnorm(100), 
        x32 = rnorm(100), x33 = rnorm(100), x34 = rnorm(100), 
        x36 = rnorm(100), x37 = rnorm(100), x39 = rnorm(100), 
        x40 = rnorm(100), x41 = rnorm(100), x42 = rnorm(100), 
        x43 = rnorm(100), x44 = rnorm(100), x46 = rnorm(100), 
        x47 = rnorm(100), x48 = rnorm(100), x49 = rnorm(100), 
        x50 = rnorm(100), x51 = rnorm(100), x52 = rnorm(100), 
        x54 = rnorm(100), x55 = rnorm(100))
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
    return(sum(d$x30))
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
    return(sum(d$x40))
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
    return(sum(d$x50))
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
    return(sum(d$x55))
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
