# File: seed.R

# ... (previous code)

# Block 2
# Updated to include both x1 and x2 as requested
m <- lm(y ~ x1 + x2, data = d)

# ... (intermediate blocks)

# Block 25
# Updated to use sd() instead of var() for proper standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (intermediate blocks)

# Block 48
# Updated to handle NAs in x3
mu_x3 <- mean(d$x3, na.rm = TRUE)

# ... (intermediate blocks)

# Block 50
# Updated to use sd() instead of var() for proper standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (rest of the script)
