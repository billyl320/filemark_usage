# ---- driver ----
set.seed(42)
d <- make_data()

# Requested changes
res_29 <- analyze_block_29(d)  # [block 29]
cnt <- sum(d$x1 > 1)

res_41 <- analyze_block_41(d)  # [block 41]
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)

res_44 <- analyze_block_44(d)  # [block 44]
cnt <- sum(d$x1 > 1)

res_47 <- analyze_block_47(d)  # [block 47]
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
