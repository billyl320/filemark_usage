# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

analyze_block_1 <- function(d) { list(summary(lm(y ~ x1, data = d))) }
analyze_block_2 <- function(d) { list(summary(lm(y ~ x2, data = d))) }
analyze_block_3 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_4 <- function(d) { list(table(d$g)) }
analyze_block_5 <- function(d) { list(mean(d$x1)) }
analyze_block_6 <- function(d) { list(sd(d$x1)) }
analyze_block_7 <- function(d) { list(mean(d$x2)) }
analyze_block_8 <- function(d) { list(sd(d$x2)) }
analyze_block_9 <- function(d) { list(mean(d$x3, na.rm = TRUE)) }
analyze_block_10 <- function(d) { list(sd(d$x3, na.rm = TRUE)) }
analyze_block_11 <- function(d) { list(summary(lm(y ~ x1, data = d[d$g == "A", ]))) }
analyze_block_12 <- function(d) { list(summary(lm(y ~ x1, data = d[d$g == "B", ]))) }
analyze_block_13 <- function(d) { list(summary(lm(y ~ x2, data = d[d$g == "A", ]))) }
analyze_block_14 <- function(d) { list(summary(lm(y ~ x2, data = d[d$g == "B", ]))) }
analyze_block_15 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_16 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_17 <- function(d) { list(cor(d$x3, d$y, use = "complete.obs")) }
analyze_block_18 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_19 <- function(d) { list(summary(lm(y ~ x1 * x2, data = d))) }
analyze_block_20 <- function(d) { list(summary(lm(y ~ x1 + x2 + g, data = d))) }
analyze_block_21 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))) }
analyze_block_22 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))) }
analyze_block_23 <- function(d) { list(mean(d$x1[d$g == "A"])) }
analyze_block_24 <- function(d) { list(mean(d$x1[d$g == "B"])) }
analyze_block_25 <- function(d) { list(mean(d$x2[d$g == "A"])) }
analyze_block_26 <- function(d) { list(mean(d$x2[d$g == "B"])) }
analyze_block_27 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "A", ]))) }
analyze_block_28 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "B", ]))) }
analyze_block_29 <- function(d) { list(summary(lm(y ~ x1 * x3, data = d))) }
analyze_block_30 <- function(d) { list(summary(lm(y ~ x2 * x3, data = d))) }
analyze_block_31 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1:x2, data = d))) }
analyze_block_32 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1:x3, data = d))) }
analyze_block_33 <- function(d) { list(summary(lm(y ~ x1 + x2 + x2:x3, data = d))) }
analyze_block_34 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g, data = d))) }
analyze_block_35 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_36 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))) }
analyze_block_37 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))) }
analyze_block_38 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_39 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "A", ]))) }
analyze_block_40 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "B", ]))) }
analyze_block_41 <- function(d) { list(summary(lm(y ~ x1 * x2 + x3, data = d))) }
analyze_block_42 <- function(d) { list(summary(lm(y ~ x1 + x2 * x3, data = d))) }
analyze_block_43 <- function(d) { list(summary(lm(y ~ x1 * x3 + x2, data = d))) }
analyze_block_44 <- function(d) { list(summary(lm(y ~ x2 * x3 + x1, data = d))) }
analyze_block_45 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g, data = d))) }
analyze_block_46 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g, data = d[d$g == "A", ]))) }
analyze_block_47 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g, data = d[d$g == "B", ]))) }
analyze_block_48 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 * g, data = d))) }
analyze_block_49 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + I(x1^2), data = d))) }
analyze_block_50 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + I(x2^2), data = d))) }
analyze_block_51 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + I(x3^2), data = d))) }
analyze_block_52 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + I(x1*x2), data = d))) }
analyze_block_53 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + I(x1*x3), data = d))) }
analyze_block_54 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + I(x2*x3), data = d))) }
analyze_block_55 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_56 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "A", ]))) }
analyze_block_57 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "B", ]))) }
analyze_block_58 <- function(d) { list(summary(lm(y ~ x1 * x2, data = d))) }
analyze_block_59 <- function(d) { list(summary(lm(y ~ x1 * x3, data = d))) }
analyze_block_60 <- function(d) { list(summary(lm(y ~ x2 * x3, data = d))) }

# ---- main ----

set.seed(123)
d <- make_data()

# Apply changes to blocks 9, 55, 56, 57, 58, 59, 60
# Block 9: Calculate mean of x3 with na.rm = TRUE
analyze_block_9 <- function(d) { list(mean(d$x3, na.rm = TRUE)) }

# Block 55: Fit linear model with y ~ x1 + x2 + x3
analyze_block_55 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }

# Block 56: Fit linear model with y ~ x1 + x2 + x3 for group A
analyze_block_56 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "A", ]))) }

# Block 57: Fit linear model with y ~ x1 + x2 + x3 for group B
analyze_block_57 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "B", ]))) }

# Block 58: Fit linear model with y ~ x1 * x2
analyze_block_58 <- function(d) { list(summary(lm(y ~ x1 * x2, data = d))) }

# Block 59: Fit linear model with y ~ x1 * x3
analyze_block_59 <- function(d) { list(summary(lm(y ~ x1 * x3, data = d))) }

# Block 60: Fit linear model with y ~ x2 * x3
analyze_block_60 <- function(d) { list(summary(lm(y ~ x2 * x3, data = d))) }

results <- list(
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
  analyze_block_60(d)
)
