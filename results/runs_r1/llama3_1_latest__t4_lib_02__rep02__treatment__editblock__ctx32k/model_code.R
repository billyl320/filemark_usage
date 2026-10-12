<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 8)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_9
cnt <- sum(d$x1 > 0)                 # [block 9]
prop <- cnt / nrow(d)
=======
cnt <- sum(d$x1 > 1)                 # [block 9]
prop <- cnt / nrow(d)
>>>>>>> REPLACE

<<<<<<< analyze_block_12
gm <- tapply(d$y, d$g, median)       # [block 12]
counts <- table(d$g)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_13
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 13]
sdz <- sd(z)
mnz <- mean(z)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<< analyze_block_15
m <- lm(y ~ x1, data = d)            # [block 15]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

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
