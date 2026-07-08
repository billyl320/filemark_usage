# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  d <- data.frame(y, x1, x2, x3)
  return(d)
}

analyze_block_1 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_2 <- function(d) {
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_3 <- function(d) {
  return(summary(lm(y ~ x3, data = d)))
}

analyze_block_4 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_5 <- function(d) {
  return(summary(lm(y ~ x1 + x3, data = d)))
}

analyze_block_6 <- function(d) {
  return(summary(lm(y ~ x2 + x3, data = d)))
}

analyze_block_7 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_8 <- function(d) {
  return(cor(d[, c("x1", "x2", "x3")]))
}

analyze_block_9 <- function(d) {
  return(table(d$x1 > 0))
}

analyze_block_10 <- function(d) {
  return(table(d$x2 > 0))
}

analyze_block_11 <- function(d) {
  return(table(d$x3 > 0))
}

analyze_block_12 <- function(d) {
  return(mean(d$y))
}

analyze_block_13 <- function(d) {
  return(sd(d$y))
}

analyze_block_14 <- function(d) {
  return(min(d$y))
}

analyze_block_15 <- function(d) {
  return(max(d$y))
}

analyze_block_16 <- function(d) {
  return(quantile(d$y, 0.25))
}

analyze_block_17 <- function(d) {
  return(quantile(d$y, 0.75))
}

analyze_block_18 <- function(d) {
  return(hist(d$y, breaks = 10))
}

analyze_block_19 <- function(d) {
  return(plot(d$x1, d$y))
}

analyze_block_20 <- function(d) {
  return(plot(d$x2, d$y))
}

analyze_block_21 <- function(d) {
  return(plot(d$x3, d$y))
}

analyze_block_22 <- function(d) {
  return(plot(d$x1, d$x2))
}

analyze_block_23 <- function(d) {
  return(plot(d$x1, d$x3))
}

analyze_block_24 <- function(d) {
  return(plot(d$x2, d$x3))
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  return(summary(z))
}

analyze_block_26 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  return(summary(z))
}

analyze_block_27 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  return(summary(z))
}

analyze_block_28 <- function(d) {
  return(sd(d$x1))
}

analyze_block_29 <- function(d) {
  return(sd(d$x2))
}

analyze_block_30 <- function(d) {
  return(sd(d$x3))
}

analyze_block_31 <- function(d) {
  return(mean(d$x1))
}

analyze_block_32 <- function(d) {
  return(mean(d$x2))
}

analyze_block_33 <- function(d) {
  return(mean(d$x3))
}

analyze_block_34 <- function(d) {
  return(median(d$x1))
}

analyze_block_35 <- function(d) {
  return(median(d$x2))
}

analyze_block_36 <- function(d) {
  return(median(d$x3))
}

analyze_block_37 <- function(d) {
  return(table(d$x1 > 1))
}

analyze_block_38 <- function(d) {
  return(table(d$x2 > 1))
}

analyze_block_39 <- function(d) {
  return(table(d$x3 > 1))
}

analyze_block_40 <- function(d) {
  return(cor(d$x1, d$y))
}

analyze_block_41 <- function(d) {
  return(cor(d$x2, d$y))
}

analyze_block_42 <- function(d) {
  return(cor(d$x3, d$y))
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(summary(m)$coefficients)
}

analyze_block_44 <- function(d) {
  return(plot(d$x1, d$y, col = "red"))
}

analyze_block_45 <- function(d) {
  return(plot(d$x2, d$y, col = "blue"))
}

analyze_block_46 <- function(d) {
  return(plot(d$x3, d$y, col = "green"))
}

analyze_block_47 <- function(d) {
  return(hist(d$x1, breaks = 10, col = "red"))
}

analyze_block_48 <- function(d) {
  return(hist(d$x2, breaks = 10, col = "blue"))
}

analyze_block_49 <- function(d) {
  return(hist(d$x3, breaks = 10, col = "green"))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  return(hist(z, breaks = 10))
}

analyze_block_51 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  return(hist(z, breaks = 10))
}

analyze_block_52 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  return(hist(z, breaks = 10))
}

analyze_block_53 <- function(d) {
  return(boxplot(d$x1, main = "x1"))
}

analyze_block_54 <- function(d) {
  return(boxplot(d$x2, main = "x2"))
}

analyze_block_55 <- function(d) {
  return(boxplot(d$x3, main = "x3"))
}

analyze_block_56 <- function(d) {
  return(pairs(d[, c("x1", "x2", "x3")]))
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  return(plot(m))
}

analyze_block_58 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_59 <- function(d) {
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_60 <- function(d) {
  return(summary(lm(y ~ x3, data = d)))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the functions and print the results
results <- list(
  block1 = analyze_block_1(d),
  block2 = analyze_block_2(d),
  block3 = analyze_block_3(d),
  block4 = analyze_block_4(d),
  block5 = analyze_block_5(d),
  block6 = analyze_block_6(d),
  block7 = analyze_block_7(d),
  block8 = analyze_block_8(d),
  block9 = analyze_block_9(d),
  block10 = analyze_block_10(d),
  block11 = analyze_block_11(d),
  block12 = analyze_block_12(d),
  block13 = analyze_block_13(d),
  block14 = analyze_block_14(d),
  block15 = analyze_block_15(d),
  block16 = analyze_block_16(d),
  block17 = analyze_block_17(d),
  block18 = analyze_block_18(d),
  block19 = analyze_block_19(d),
  block20 = analyze_block_20(d),
  block21 = analyze_block_21(d),
  block22 = analyze_block_22(d),
  block23 = analyze_block_23(d),
  block24 = analyze_block_24(d),
  block25 = analyze_block_25(d),
  block26 = analyze_block_26(d),
  block27 = analyze_block_27(d),
  block28 = analyze_block_28(d),
  block29 = analyze_block_29(d),
  block30 = analyze_block_30(d),
  block31 = analyze_block_31(d),
  block32 = analyze_block_32(d),
  block33 = analyze_block_33(d),
  block34 = analyze_block_34(d),
  block35 = analyze_block_35(d),
  block36 = analyze_block_36(d),
  block37 = analyze_block_37(d),
  block38 = analyze_block_38(d),
  block39 = analyze_block_39(d),
  block40 = analyze_block_40(d),
  block41 = analyze_block_41(d),
  block42 = analyze_block_42(d),
  block43 = analyze_block_43(d),
  block44 = analyze_block_44(d),
  block45 = analyze_block_45(d),
  block46 = analyze_block_46(d),
  block47 = analyze_block_47(d),
  block48 = analyze_block_48(d),
  block49 = analyze_block_49(d),
  block50 = analyze_block_50(d),
  block51 = analyze_block_51(d),
  block52 = analyze_block_52(d),
  block53 = analyze_block_53(d),
  block54 = analyze_block_54(d),
  block55 = analyze_block_55(d),
  block56 = analyze_block_56(d),
  block57 = analyze_block_57(d),
  block58 = analyze_block_58(d),
  block59 = analyze_block_59(d),
  block60 = analyze_block_60(d)
)

# Print the results (you might want to adjust this based on how you want to view them)
for (name in names(results)) {
  cat("---", name, "---\n")
  print(results[[name]])
  cat("\n")
}
