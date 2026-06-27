# ... (previous code remains unchanged)

# Block 2: Updated to include x2 in the model
m <- lm(y ~ x1 + x2, data = d) 

# ... (intermediate code remains unchanged)

# Block 25: Updated to use sd() instead of var() for standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (intermediate code remains unchanged)

# Block 50: Updated to use sd() instead of var() for standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (intermediate code remains unchanged)

# Block 73: Updated to handle NA values in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... (intermediate code remains unchanged)

# Block 76: Updated the threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (rest of the code remains unchanged)
