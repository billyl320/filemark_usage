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
res_11 <- analyze_block_11(d) # [block 11]
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

# ... rest of the code remains the same ...

res_13 <- analyze_block_13(d) # [block 13]
m <- lm(y ~ x1 + x2, data = d)

# ... rest of the code remains the same ...

res_22 <- analyze_block_22(d)
cnt <- sum(d$x1 > 1) # [block 22]

# ... rest of the code remains the same ...

res_33 <- analyze_block_33(d) # [block 33]
m <- lm(y ~ x1 + x2, data = d)

# ... rest of the code remains the same ...
