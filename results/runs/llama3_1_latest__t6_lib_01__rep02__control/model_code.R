# Analyze Block 60
res_60 <- analyze_block_60(d)
res_60$cnt <- sum(d$x1 > 1) # count observations with x1 > 1

# Analyze Block 58
res_58 <- analyze_block_58(d)
res_58$gm <- tapply(d$y, d$g, mean) # compute group means of y by g (mean)

# Analyze Block 61
res_61 <- analyze_block_61(d)
res_61$m <- lm(y ~ x1 + x2, data = d) # include x2 in the linear model

# Analyze Block 59
res_59 <- analyze_block_59(d)
res_59$z <- (d$x1 - mean(d$x1)) / sd(d$x1) # standardize x1 by dividing by sd(x1)

# Analyze Block 57
res_57 <- analyze_block_57(d)
res_57$mu_x3 <- mean(d$x3, na.rm = TRUE) # compute the mean of x3 with na.rm = TRUE
