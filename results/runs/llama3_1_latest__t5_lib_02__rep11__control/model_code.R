# Analyze blocks 14, 16, 24, and 42

res_14 <- analyze_block_14(d)
res_14$cnt <- sum(d$x1 > 1) # Count observations with x1 > 1

res_16 <- analyze_block_16(d)
res_16$mu <- mean(d$x3, na.rm = TRUE) # Compute the mean of x3 with na.rm = TRUE

res_24 <- analyze_block_24(d)
res_24$cnt <- sum(d$x1 > 1) # Count observations with x1 > 1

res_42 <- analyze_block_42(d)
res_42$gm <- tapply(d$y, d$g, mean) # Compute group means of y by g (mean, not median)
