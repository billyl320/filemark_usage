# ---- functions ----

make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    x3 <- rnorm(n, mean = NA, sd = 1)  # Introduce some missing values in x3
    y <- 2 * x1 + 3 * x2 + rnorm(n)
    data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

analyze_block_1 <- function(d) {
    summary(d)
}

analyze_block_2 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_3 <- function(d) {
    lm(y ~ x1, data = d)
}

analyze_block_4 <- function(d) {
    mean(d$x1)
}

analyze_block_5 <- function(d) {
    sd(d$x1)
}

analyze_block_6 <- function(d) {
    var(d$x1)
}

analyze_block_7 <- function(d) {
    range(d$x1)
}

analyze_block_8 <- function(d) {
    quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_9 <- function(d) {
    IQR(d$x1)
}

analyze_block_10 <- function(d) {
    sd(d$x1) / sqrt(nrow(d))
}

analyze_block_11 <- function(d) {
    t.test(d$x1)$conf.int
}

analyze_block_12 <- function(d) {
    hist(d$x1, plot = FALSE)
}

analyze_block_13 <- function(d) {
    boxplot(d$x1, plot = FALSE)
}

analyze_block_14 <- function(d) {
    density(d$x1)
}

analyze_block_15 <- function(d) {
    qqnorm(d$x1)
}

analyze_block_16 <- function(d) {
    ecdf(d$x1)
}

analyze_block_17 <- function(d) {
    mean(d$y)
}

analyze_block_18 <- function(d) {
    sd(d$y)
}

analyze_block_19 <- function(d) {
    var(d$y)
}

analyze_block_20 <- function(d) {
    range(d$y)
}

analyze_block_21 <- function(d) {
    quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_22 <- function(d) {
    IQR(d$y)
}

analyze_block_23 <- function(d) {
    sd(d$y) / sqrt(nrow(d))
}

analyze_block_24 <- function(d) {
    t.test(d$y)$conf.int
}

analyze_block_25 <- function(d) {
    hist(d$y, plot = FALSE)
}

analyze_block_26 <- function(d) {
    boxplot(d$y, plot = FALSE)
}

analyze_block_27 <- function(d) {
    density(d$y)
}

analyze_block_28 <- function(d) {
    qqnorm(d$y)
}

analyze_block_29 <- function(d) {
    ecdf(d$y)
}

analyze_block_30 <- function(d) {
    cor(d$x1, d$x2)
}

analyze_block_31 <- function(d) {
    lm(y ~ x2, data = d)
}

analyze_block_32 <- function(d) {
    mean(d$x2)
}

analyze_block_33 <- function(d) {
    sd(d$x2)
}

analyze_block_34 <- function(d) {
    var(d$x2)
}

analyze_block_35 <- function(d) {
    range(d$x2)
}

analyze_block_36 <- function(d) {
    quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_37 <- function(d) {
    IQR(d$x2)
}

analyze_block_38 <- function(d) {
    sd(d$x2) / sqrt(nrow(d))
}

analyze_block_39 <- function(d) {
    t.test(d$x2)$conf.int
}

analyze_block_40 <- function(d) {
    hist(d$x2, plot = FALSE)
}

analyze_block_41 <- function(d) {
    boxplot(d$x2, plot = FALSE)
}

analyze_block_42 <- function(d) {
    density(d$x2)
}

analyze_block_43 <- function(d) {
    qqnorm(d$x2)
}

analyze_block_44 <- function(d) {
    ecdf(d$x2)
}

analyze_block_45 <- function(d) {
    cor(d$x1, d$x3)
}

analyze_block_46 <- function(d) {
    lm(y ~ x3, data = d)
}

analyze_block_47 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_48 <- function(d) {
    sd(d$x3, na.rm = TRUE)
}

analyze_block_49 <- function(d) {
    var(d$x3, na.rm = TRUE)
}

analyze_block_50 <- function(d) {
    range(d$x3, na.rm = TRUE)
}

analyze_block_51 <- function(d) {
    quantile(d$x3, probs = c(0.25, 0.5, 0.75), na.rm = TRUE)
}

analyze_block_52 <- function(d) {
    IQR(d$x3, na.rm = TRUE)
}

analyze_block_53 <- function(d) {
    sd(d$x3, na.rm = TRUE) / sqrt(nrow(d))
}

analyze_block_54 <- function(d) {
    t.test(d$x3, na.rm = TRUE)$conf.int
}

analyze_block_55 <- function(d) {
    hist(d$x3, plot = FALSE)
}

analyze_block_56 <- function(d) {
    boxplot(d$x3, plot = FALSE)
}

analyze_block_57 <- function(d) {
    density(d$x3, na.rm = TRUE)
}

analyze_block_58 <- function(d) {
    qqnorm(d$x3, na.rm = TRUE)
}

analyze_block_59 <- function(d) {
    ecdf(d$x3, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_61 <- function(d) {
    sum(d$x1 > 1, na.rm = TRUE)
}

analyze_block_62 <- function(d) {
    lm(y ~ x1 + x2, data = d)
}

analyze_block_63 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_64 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_65 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_66 <- function(d) {
    lm(y ~ x2 + x3, data = d)
}

analyze_block_67 <- function(d) {
    cor(d$x2, d$x3)
}

analyze_block_68 <- function(d) {
    mean(d$y)
}

analyze_block_69 <- function(d) {
    sd(d$y)
}

analyze_block_70 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_71 <- function(d) {
    sum(d$x1 > 1, na.rm = TRUE)
}

analyze_block_72 <- function(d) {
    lm(y ~ x1 + x2, data = d)
}

analyze_block_73 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_75 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_76 <- function(d) {
    sum(d$x1 > 0, na.rm = TRUE)
}

analyze_block_77 <- function(d) {
    lm(y ~ x2 + x3, data = d)
}

analyze_block_78 <- function(d) {
    cor(d$x2, d$x3)
}

analyze_block_79 <- function(d) {
    mean(d$y)
}

analyze_block_80 <- function(d) {
    sd(d$y)
}

# ---- driver ----

d <- make_data()

res1 <- analyze_block_1(d)
res2 <- analyze_block_2(d)
res3 <- analyze_block_3(d)
res4 <- analyze_block_4(d)
res5 <- analyze_block_5(d)
res6 <- analyze_block_6(d)
res7 <- analyze_block_7(d)
res8 <- analyze_block_8(d)
res9 <- analyze_block_9(d)
res10 <- analyze_block_10(d)
res11 <- analyze_block_11(d)
res12 <- analyze_block_12(d)
res13 <- analyze_block_13(d)
res14 <- analyze_block_14(d)
res15 <- analyze_block_15(d)
res16 <- analyze_block_16(d)
res17 <- analyze_block_17(d)
res18 <- analyze_block_18(d)
res19 <- analyze_block_19(d)
res20 <- analyze_block_20(d)
res21 <- analyze_block_21(d)
res22 <- analyze_block_22(d)
res23 <- analyze_block_23(d)
res24 <- analyze_block_24(d)
res25 <- analyze_block_25(d)
res26 <- analyze_block_26(d)
res27 <- analyze_block_27(d)
res28 <- analyze_block_28(d)
res29 <- analyze_block_29(d)
res30 <- analyze_block_30(d)
res31 <- analyze_block_31(d)
res32 <- analyze_block_32(d)
res33 <- analyze_block_33(d)
res34 <- analyze_block_34(d)
res35 <- analyze_block_35(d)
res36 <- analyze_block_36(d)
res37 <- analyze_block_37(d)
res38 <- analyze_block_38(d)
res39 <- analyze_block_39(d)
res40 <- analyze_block_40(d)
res41 <- analyze_block_41(d)
res42 <- analyze_block_42(d)
res43 <- analyze_block_43(d)
res44 <- analyze_block_44(d)
res45 <- analyze_block_45(d)
res46 <- analyze_block_46(d)
res47 <- analyze_block_47(d)
res48 <- analyze_block_48(d)
res49 <- analyze_block_49(d)
res50 <- analyze_block_50(d)
res51 <- analyze_block_51(d)
res52 <- analyze_block_52(d)
res53 <- analyze_block_53(d)
res54 <- analyze_block_54(d)
res55 <- analyze_block_55(d)
res56 <- analyze_block_56(d)
res57 <- analyze_block_57(d)
res58 <- analyze_block_58(d)
res59 <- analyze_block_59(d)
res60 <- analyze_block_60(d)
res61 <- analyze_block_61(d)
res62 <- analyze_block_62(d)
res63 <- analyze_block_63(d)
res64 <- analyze_block_64(d)
res65 <- analyze_block_65(d)
res66 <- analyze_block_66(d)
res67 <- analyze_block_67(d)
res68 <- analyze_block_68(d)
res69 <- analyze_block_69(d)
res70 <- analyze_block_70(d)
res71 <- analyze_block_71(d)
res72 <- analyze_block_72(d)
res73 <- analyze_block_73(d)
res74 <- analyze_block_74(d)
res75 <- analyze_block_75(d)
res76 <- analyze_block_76(d)
res77 <- analyze_block_77(d)
res78 <- analyze_block_78(d)
res79 <- analyze_block_79(d)
res80 <- analyze_block_80(d)

# Print results
print(res1)
print(res2)
print(res3)
print(res4)
print(res5)
print(res6)
print(res7)
print(res8)
print(res9)
print(res10)
print(res11)
print(res12)
print(res13)
print(res14)
print(res15)
print(res16)
print(res17)
print(res18)
print(res19)
print(res20)
print(res21)
print(res22)
print(res23)
print(res24)
print(res25)
print(res26)
print(res27)
print(res28)
print(res29)
print(res30)
print(res31)
print(res32)
print(res33)
print(res34)
print(res35)
print(res36)
print(res37)
print(res38)
print(res39)
print(res40)
print(res41)
print(res42)
print(res43)
print(res44)
print(res45)
print(res46)
print(res47)
print(res48)
print(res49)
print(res50)
print(res51)
print(res52)
print(res53)
print(res54)
print(res55)
print(res56)
print(res57)
print(res58)
print(res59)
print(res60)
print(res61)
print(res62)
print(res63)
print(res64)
print(res65)
print(res66)
print(res67)
print(res68)
print(res69)
print(res70)
print(res71)
print(res72)
print(res73)
print(res74)
print(res75)
print(res76)
print(res77)
print(res78)
print(res79)
print(res80)
