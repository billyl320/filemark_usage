# ... (previous code remains unchanged)

# Block 2: Updated to include x2
m <- lm(y ~ x1 + x2, data = d) 

# ... (blocks 3 through 24 remain unchanged)

# Block 25: Updated to use sd() instead of var()
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (blocks 26 through 49 remain unchanged)

# Block 50: Updated to use sd() instead of var()
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (blocks 51 through 72 remain unchanged)

# Block 73: Updated to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... (block 74 and 75 remain unchanged)

# Block 76: Updated threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (remaining code remains unchanged)
