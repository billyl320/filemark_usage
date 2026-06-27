# ... [previous code remains unchanged] ...

# Block 22
# Updated to include x2 as requested
m <- lm(y ~ x1 + x2, data = d)

# ... [intermediate blocks remain unchanged] ...

# Block 25
# Updated to use sd() instead of var() for proper standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... [intermediate blocks remain unchanged] ...

# Block 48
# Updated to include na.rm = TRUE to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... [intermediate blocks remain unchanged] ...

# Block 50
# Updated to use sd() instead of var() for proper standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... [rest of the script remains unchanged] ...
