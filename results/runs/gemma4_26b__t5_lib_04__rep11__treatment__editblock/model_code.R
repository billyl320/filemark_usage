# ... (previous code remains unchanged)

# Updated block 11 to use standard deviation instead of variance
# [Previously: z <- (x - mean(x)) / var(x)]
z <- (d$x1 - mean(d$x1)) / sd(d$x1) 

# ... (lines between 11 and 22)

# Updated block 13 to include x2 as a predictor
m13 <- lm(y ~ x1 + x2, data = d)

# ... (lines between 13 and 22)

# Updated block 22 to use the correct threshold of 1
cnt_22 <- sum(d$x1 > 1)

# ... (lines between 22 and 33)

# Updated block 33 to include x2 as a predictor
m33 <- lm(y ~ x1 + x2, data = d)

# ... (rest of the code remains unchanged)
