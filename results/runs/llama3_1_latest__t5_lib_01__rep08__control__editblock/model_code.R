# ---- driver ----
set.seed(42)
d <- make_data()

res_15 <- analyze_block_15(d) # Count observations with x1 > 1
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)

res_13 <- analyze_block_13(d) # Compute group means of y by g (mean, not median)
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)

res_20 <- analyze_block_20(d) # Count observations with x1 > 1
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)

res_23 <- analyze_block_23(d) # Compute group means of y by g (mean, not median)
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
