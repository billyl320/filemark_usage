# ... (previous code remains unchanged)

# Block 22
# Updated to include x2 as requested in feedback
m <- lm(y ~ x1 + x2, data = d)

# ... (blocks 23-24 remain unchanged)

# Block 25
# Updated to use sd() instead of var() for proper standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (blocks 26-47 remain unchanged)

# Block 48
# Updated to include na.rm = TRUE to handle NAs in x3
mu_x3 <- mean(d$x3, na.rm = TRUE)

# ... (blocks 49 remain unchanged)

# Block 50
# Updated to use sd() instead of var() for proper standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (remaining code remains unchanged)
