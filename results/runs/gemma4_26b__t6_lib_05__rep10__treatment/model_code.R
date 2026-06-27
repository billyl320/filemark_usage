# ... (previous code remains unchanged)

# Block 2
m <- lm(y ~ x1 + x2, data = d) # Updated to include x2 as per feedback

# ... (intermediate blocks 3-24 remain unchanged)

# Block 25
z <- (x - mean(x)) / sd(x) # Updated to use sd(x) instead of var(x)

# ... (intermediate blocks 26-49 remain unchanged)

# Block 50
z <- (x - mean(x)) / sd(x) # Updated to use sd(x) instead of var(x)

# ... (intermediate blocks 51-72 remain unchanged)

# Block 73
mu <- mean(x, na.rm = TRUE) # Updated to include na.rm = TRUE to handle NAs

# ... (intermediate blocks 74-75 remain unchanged)

# Block 76
cnt <- sum(d$x1 > 1) # Updated threshold from 0 to 1 as per feedback

# ... (remaining code remains unchanged)
