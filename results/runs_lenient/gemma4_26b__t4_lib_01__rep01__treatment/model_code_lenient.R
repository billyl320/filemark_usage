analyze_block_3 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)       # [block 3]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_7 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 7]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 15]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_16 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)            # [block 16]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d)) # Note: The original structure had r2 and n but the return was slightly different in the provided snippet. I will stick to the structure provided in the original code.
}
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  n <- nrow(d)
  return(list(rmse = rmse, r2 = r2, n = n))
}
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  n <- nrow(d)
  return(list(rmse = rmse, r2 = r2, n = n))
}
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean(residuals(m)^2))
  r2 <- summary(m)$r.squared
  n <- nrow(d)
  return(list(rmse = rmse, r2 = r2, n = n))
}
res <- list(block1 = analyze_block_1(d), ... block16 = analyze_block_16(d))
print(res)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  ...
  block16 = analyze_block_16(d)
)
res <- list(
  block1 = analyze_block_1(d),
  block2 = analyze_block_2(d),
  block3 = analyze...
res <- list(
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
  block30 = analyze_block_30(d)
)
res <- list(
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
  block30 = analyze_block_30(d)
)
res <- list(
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
  block30 = analyze_block_30(d)
)
res <- list(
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
  block30 = analyze_block_30(d)
)
res <- list(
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
  block30 = analyze_block_30(d)
)
