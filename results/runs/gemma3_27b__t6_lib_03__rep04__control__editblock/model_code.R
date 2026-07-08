# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) { list(summary(d$y)) }
analyze_block_2 <- function(d) { list(sd(d$y)) }
analyze_block_3 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_4 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_5 <- function(d) { list(cor(d$x3, d$y, use = "complete.obs")) }
analyze_block_6 <- function(d) { list(table(d$g)) }
analyze_block_7 <- function(d) { list(mean(d$y[d$g == "A"])) }
analyze_block_8 <- function(d) { list(mean(d$y[d$g == "B"])) }
analyze_block_9 <- function(d) { list(mean(d$y[d$g == "C"])) }
analyze_block_10 <- function(d) { list(sd(d$x1)) }
analyze_block_11 <- function(d) { list(sd(d$x2)) }
analyze_block_12 <- function(d) { list(sd(d$x3, na.rm = TRUE)) }
analyze_block_13 <- function(d) { list(mean(d$x1, na.rm = TRUE)) }
analyze_block_14 <- function(d) { list(mean(d$x2, na.rm = TRUE)) }
analyze_block_15 <- function(d) { list(mean(d$x3, na.rm = TRUE)) }
analyze_block_16 <- function(d) { list(summary(lm(y ~ x1, data = d))) }
analyze_block_17 <- function(d) { list(summary(lm(y ~ x2, data = d))) }
analyze_block_18 <- function(d) { list(summary(lm(y ~ x3, data = d, na.action = na.omit))) }
analyze_block_19 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_20 <- function(d) { list(summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))) }
analyze_block_21 <- function(d) { list(summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))) }
analyze_block_22 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))) }
analyze_block_23 <- function(d) { list(table(d$g, useNA = "ifany")) }
analyze_block_24 <- function(d) { list(mean(d$y[d$g == "A"])) }
analyze_block_25 <- function(d) { list(mean(d$y[d$g == "B"])) }
analyze_block_26 <- function(d) { list(mean(d$y[d$g == "C"])) }
analyze_block_27 <- function(d) { list(sd(d$x1[d$g == "A"])) }
analyze_block_28 <- function(d) { list(sd(d$x1[d$g == "B"])) }
analyze_block_29 <- function(d) { list(sd(d$x1[d$g == "C"])) }
analyze_block_30 <- function(d) { list(summary(lm(y ~ x1, data = d[d$g == "A"]))) }
analyze_block_31 <- function(d) { list(summary(lm(y ~ x1, data = d[d$g == "B"]))) }
analyze_block_32 <- function(d) { list(summary(lm(y ~ x1, data = d[d$g == "C"]))) }
analyze_block_33 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d[d$g == "A"]))) }
analyze_block_34 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d[d$g == "B"]))) }
analyze_block_35 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d[d$g == "C"]))) }
analyze_block_36 <- function(d) { list(cor(d$x1, d$x2)) }
analyze_block_37 <- function(d) { list(cor(d$x1, d$x3, use = "complete.obs")) }
analyze_block_38 <- function(d) { list(cor(d$x2, d$x3, use = "complete.obs")) }
analyze_block_39 <- function(d) { list(summary(lm(x1 ~ x2, data = d))) }
analyze_block_40 <- function(d) { list(summary(lm(x1 ~ x3, data = d, na.action = na.omit))) }
analyze_block_41 <- function(d) { list(summary(lm(x2 ~ x3, data = d, na.action = na.omit))) }
analyze_block_42 <- function(d) { list(mean(d$y[d$x1 > 0])) }
analyze_block_43 <- function(d) { list(mean(d$y[d$x1 < 0])) }
analyze_block_44 <- function(d) { list(mean(d$y[d$x2 > 0])) }
analyze_block_45 <- function(d) { list(mean(d$y[d$x2 < 0])) }
analyze_block_46 <- function(d) { list(mean(d$y[d$x3 > 0, na.rm = TRUE])) }
analyze_block_47 <- function(d) { list(mean(d$y[d$x3 < 0, na.rm = TRUE])) }
analyze_block_48 <- function(d) { list(summary(lm(y ~ x1 * x2, data = d))) }
analyze_block_49 <- function(d) { list(summary(lm(y ~ x1 * x3, data = d, na.action = na.omit))) }
analyze_block_50 <- function(d) { list(summary(lm(y ~ x2 * x3, data = d, na.action = na.omit))) }
analyze_block_51 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1:x2, data = d))) }
analyze_block_52 <- function(d) { list(summary(lm(y ~ x1 + x3 + x1:x3, data = d, na.action = na.omit))) }
analyze_block_53 <- function(d) { list(summary(lm(y ~ x2 + x3 + x2:x3, data = d, na.action = na.omit))) }
analyze_block_54 <- function(d) { list(sd(d$x1)) }
analyze_block_55 <- function(d) {
  # Standardize x1
  d$x1_std <- d$x1 / sd(d$x1)
  list(sd(d$x1_std))
}
analyze_block_56 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_57 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_58 <- function(d) { list(mean(d$x3, na.rm = TRUE)) }
analyze_block_59 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_60 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_61 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_62 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_63 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_64 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_65 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_66 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_67 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_68 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_69 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_70 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }

# ---- main ----
set.seed(123)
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
