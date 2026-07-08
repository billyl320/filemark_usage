# ... (previous code remains unchanged)

# Block 2 updated: Changed division from var() to sd() for correct standardization
# Block 5 updated: Added na.rm = TRUE to handle NAs in x3
# Block 44 updated: Included x2 in the linear model
# Block 89 updated: Included x2 in the linear model
# Block 95 updated: Added na.rm = TRUE to handle NAs in x3

# ... (lines 1-1)

# Block 2
# z <- (x - mean(x)) / sd(x)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (lines 10-40)

# Block 5
mu_x3 <- mean(d$x3, na.rm = TRUE)

# ... (lines 45-43)

# Block 44
m44 <- lm(y ~ x1 + x2, data = d)

# ... (lines 45-88)

# Block 89
m89 <- lm(y ~ x1 + x2, data = d)

# ... (lines 90-94)

# Block 95
mu_x3_95 <- mean(d$x3, na.rm = TRUE)

# ... (rest of the code remains unchanged)
