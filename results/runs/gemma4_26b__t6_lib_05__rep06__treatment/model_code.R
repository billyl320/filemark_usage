# ... (previous code)

# Block 2: Updated to include x2
m <- lm(y ~ x1 + x2, data = d) 

# ... (intermediate code)

# Block 25: Updated to use sd() instead of var()
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (intermediate code)

# Block 50: Updated to use sd() instead of var()
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (intermediate code)

# Block 73: Updated to handle NAs in x3
mu_x3 <- mean(d$x3, na.rm = TRUE)

# ... (intermediate code)

# Block 76: Updated threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (rest of the code)
