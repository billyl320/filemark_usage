# ---- driver ----
set.seed(42)
d <- make_data()

# ... (rest of the code remains the same)

res_5 <- analyze_block_5(d)
gm <- tapply(d$y, d$g, mean)       # [block 5]

res_11 <- analyze_block_11(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]

res_33 <- analyze_block_33(d)
m <- lm(y ~ x1 + x2, data = d)      # [block 33]

res_77 <- analyze_block_77(d)
cnt <- sum(d$x1 > 1)                # [block 77]

res_86 <- analyze_block_86(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 86]
