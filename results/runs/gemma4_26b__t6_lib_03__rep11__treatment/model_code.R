# ... (previous blocks 1)

# block 2
# Updated to use sd() instead of var() for proper standardization
z <- (x - mean(x)) / sd(x)

# ... (blocks 3-4)

# block 5
# Updated to handle NA values in x3
mu_x3 <- mean(d$x3, na.rm = TRUE)

# ... (blocks 6-43)

# block 44
# Updated to include x2 in the model
m44 <- lm(y ~ x1 + x2, data = d)

# ... (blocks 45-88)

# block 89
# Updated to include x2 in the model
m89 <- lm(y ~ x1 + x2, data = d)

# ... (blocks 90-94)

# block 95
# Updated to handle NA values in x3
mu_x3_95 <- mean(d$x3, na.rm = TRUE)

# ... (remaining blocks)
