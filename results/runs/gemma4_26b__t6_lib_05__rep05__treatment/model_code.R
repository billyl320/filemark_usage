# ... (previous code remains unchanged)

# Block 2: Updated to include x2
m <- lm(y ~ x1 + x2, data = d) 

# ... (lines 21-24 remain unchanged)

# Block 25: Updated to use sd() instead of var()
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (lines 26-49 remain unchanged)

# Block 50: Updated to use sd() instead of var()
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (lines 52-72 remain unchanged)

# Block 73: Updated to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... (lines 75-75 remain unchanged)

# Block 76: Updated threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (rest of the script remains unchanged)
