>>>>>>> make_data
<<<<<<< make_data
x1 <- rnorm(n)
x2 <- runif(n, -1, 1)
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
x4 <- as.numeric(rpois(n, 3))
g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
data.frame(y, x1, x2, x3, x4, g)
=======
x1 <- rnorm(n)
x2 <- runif(n, -1, 1)
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
x4 <- as.numeric(rpois(n, 3))
g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
data.frame(y, x1, x2, x3, x4, g)
>>>>>>> make_data

<<<<<<< analyze_block_1
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1, data = d)            # [block 1]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 1]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< analyze_block_20
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)                 # [block 20]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 20]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_20

<<<<<<< analyze_block_28
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, median)       # [block 28]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 28]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_28

<<<<<<< analyze_block_37
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 37]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_37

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

