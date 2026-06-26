# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) { list(summary(d$x1)) }
analyze_block_2 <- function(d) { list(summary(d$x2)) }
analyze_block_3 <- function(d) { list(summary(d$x3)) }
analyze_block_4 <- function(d) { list(summary(d$y)) }
analyze_block_5 <- function(d) { list(summary(d$g)) }
analyze_block_6 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_7 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_8 <- function(d) { list(cor(d$x3, d$y)) }
analyze_block_9 <- function(d) { list(table(d$g)) }
analyze_block_10 <- function(d) { list(mean(d$x1[d$g == "A"])) }
analyze_block_11 <- function(d) { list(mean(d$x1[d$g == "B"])) }
analyze_block_12 <- function(d) { list(mean(d$x1[d$g == "C"])) }
analyze_block_13 <- function(d) { list(mean(d$y[d$g == "A"])) }
analyze_block_14 <- function(d) { list(mean(d$y[d$g == "B"])) }
analyze_block_15 <- function(d) { list(mean(d$y[d$g == "C"])) }
analyze_block_16 <- function(d) { list(sd(d$x1)) }
analyze_block_17 <- function(d) { list(sd(d$x2)) }
analyze_block_18 <- function(d) { list(sd(d$x3)) }
analyze_block_19 <- function(d) { list(sd(d$y)) }
analyze_block_20 <- function(d) { list(nrow(d)) }
analyze_block_21 <- function(d) { list(summary(lm(y ~ x1, data = d))) }
analyze_block_22 <- function(d) { list(summary(lm(y ~ x2, data = d))) }
analyze_block_23 <- function(d) { list(summary(lm(y ~ x3, data = d))) }
analyze_block_24 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_25 <- function(d) { list(summary(lm(y ~ x1 + x3, data = d))) }
analyze_block_26 <- function(d) { list(summary(lm(y ~ x2 + x3, data = d))) }
analyze_block_27 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_28 <- function(d) { list(summary(lm(y ~ x1 * x2, data = d))) }
analyze_block_29 <- function(d) { list(summary(lm(y ~ x1 * x3, data = d))) }
analyze_block_30 <- function(d) { list(summary(lm(y ~ x2 * x3, data = d))) }
analyze_block_31 <- function(d) { list(summary(lm(y ~ x1 + x2 + g, data = d))) }
analyze_block_32 <- function(d) { list(summary(lm(y ~ x1 + x3 + g, data = d))) }
analyze_block_33 <- function(d) { list(summary(lm(y ~ x2 + x3 + g, data = d))) }
analyze_block_34 <- function(d) { list(summary(lm(y ~ x1 * g, data = d))) }
analyze_block_35 <- function(d) { list(summary(lm(y ~ x2 * g, data = d))) }
analyze_block_36 <- function(d) { list(summary(lm(y ~ x3 * g, data = d))) }
analyze_block_37 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g, data = d))) }
analyze_block_38 <- function(d) { list(mean(d$x1, na.rm = TRUE)) }
analyze_block_39 <- function(d) { list(mean(d$x2, na.rm = TRUE)) }
analyze_block_40 <- function(d) { list(mean(d$x3, na.rm = TRUE)) }
analyze_block_41 <- function(d) { list(mean(d$y, na.rm = TRUE)) }
analyze_block_42 <- function(d) { list(sd(d$x1, na.rm = TRUE)) }
analyze_block_43 <- function(d) { list(sd(d$x2, na.rm = TRUE)) }
analyze_block_44 <- function(d) { list(sd(d$x3, na.rm = TRUE)) }
analyze_block_45 <- function(d) { list(sd(d$y, na.rm = TRUE)) }
analyze_block_46 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(d$x1_std))
}
analyze_block_47 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std, data = d)))
}
analyze_block_48 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x2, data = d)))
}
analyze_block_49 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x3, data = d)))
}
analyze_block_50 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x2 + x3, data = d)))
}
analyze_block_51 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std * x2, data = d)))
}
analyze_block_52 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std * x3, data = d)))
}
analyze_block_53 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x2 + g, data = d)))
}
analyze_block_54 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x3 + g, data = d)))
}
analyze_block_55 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x2 + x3 + g, data = d)))
}
analyze_block_56 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std * g, data = d)))
}
analyze_block_57 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x2 * g, data = d)))
}
analyze_block_58 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x3 * g, data = d)))
}
analyze_block_59 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x2 + x3 * g, data = d)))
}
analyze_block_60 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_std + x2 * x3 + g, data = d)))
}
analyze_block_61 <- function(d) {
  list(mean(d$x3, na.rm = TRUE))
}
analyze_block_62 <- function(d) {
  list(summary(lm(y ~ x1 + x2, data = d)))
}
analyze_block_63 <- function(d) {
  list(summary(lm(y ~ x1 + x3, data = d)))
}
analyze_block_64 <- function(d) {
  list(summary(lm(y ~ x2 + x3, data = d)))
}
analyze_block_65 <- function(d) {
  list(summary(lm(y ~ x1 + x2 + x3, data = d)))
}
analyze_block_66 <- function(d) {
  list(summary(lm(y ~ x1 * x2, data = d)))
}
analyze_block_67 <- function(d) {
  list(summary(lm(y ~ x1 * x3, data = d)))
}
analyze_block_68 <- function(d) {
  list(summary(lm(y ~ x2 * x3, data = d)))
}
analyze_block_69 <- function(d) {
  list(summary(lm(y ~ x1 + x2 + g, data = d)))
}
analyze_block_70 <- function(d) {
  list(summary(lm(y ~ x1 + x3 + g, data = d)))
}
# ---- main ----
set.seed(123)
d <- make_data()

res <- list()
res[[1]] <- analyze_block_1(d)
res[[2]] <- analyze_block_2(d)
res[[3]] <- analyze_block_3(d)
res[[4]] <- analyze_block_4(d)
res[[5]] <- analyze_block_5(d)
res[[6]] <- analyze_block_6(d)
res[[7]] <- analyze_block_7(d)
res[[8]] <- analyze_block_8(d)
res[[9]] <- analyze_block_9(d)
res[[10]] <- analyze_block_10(d)
res[[11]] <- analyze_block_11(d)
res[[12]] <- analyze_block_12(d)
res[[13]] <- analyze_block_13(d)
res[[14]] <- analyze_block_14(d)
res[[15]] <- analyze_block_15(d)
res[[16]] <- analyze_block_16(d)
res[[17]] <- analyze_block_17(d)
res[[18]] <- analyze_block_18(d)
res[[19]] <- analyze_block_19(d)
res[[20]] <- analyze_block_20(d)
res[[21]] <- analyze_block_21(d)
res[[22]] <- analyze_block_22(d)
res[[23]] <- analyze_block_23(d)
res[[24]] <- analyze_block_24(d)
res[[25]] <- analyze_block_25(d)
res[[26]] <- analyze_block_26(d)
res[[27]] <- analyze_block_27(d)
res[[28]] <- analyze_block_28(d)
res[[29]] <- analyze_block_29(d)
res[[30]] <- analyze_block_30(d)
res[[31]] <- analyze_block_31(d)
res[[32]] <- analyze_block_32(d)
res[[33]] <- analyze_block_33(d)
res[[34]] <- analyze_block_34(d)
res[[35]] <- analyze_block_35(d)
res[[36]] <- analyze_block_36(d)
res[[37]] <- analyze_block_37(d)
res[[38]] <- analyze_block_38(d)
res[[39]] <- analyze_block_39(d)
res[[40]] <- analyze_block_40(d)
res[[41]] <- analyze_block_41(d)
res[[42]] <- analyze_block_42(d)
res[[43]] <- analyze_block_43(d)
res[[44]] <- analyze_block_44(d)
res[[45]] <- analyze_block_45(d)
res[[46]] <- analyze_block_46(d)
res[[47]] <- analyze_block_47(d)
res[[48]] <- analyze_block_48(d)
res[[49]] <- analyze_block_49(d)
res[[50]] <- analyze_block_50(d)
res[[51]] <- analyze_block_51(d)
res[[52]] <- analyze_block_52(d)
res[[53]] <- analyze_block_53(d)
res[[54]] <- analyze_block_54(d)
res[[55]] <- analyze_block_55(d)
res[[56]] <- analyze_block_56(d)
res[[57]] <- analyze_block_57(d)
res[[58]] <- analyze_block_58(d)
res[[59]] <- analyze_block_59(d)
res[[60]] <- analyze_block_60(d)
res[[61]] <- analyze_block_61(d)
res[[62]] <- analyze_block_62(d)
res[[63]] <- analyze_block_63(d)
res[[64]] <- analyze_block_64(d)
res[[65]] <- analyze_block_65(d)
res[[66]] <- analyze_block_66(d)
res[[67]] <- analyze_block_67(d)
res[[68]] <- analyze_block_68(d)
res[[69]] <- analyze_block_69(d)
res[[70]] <- analyze_block_70(d)

print(res)
