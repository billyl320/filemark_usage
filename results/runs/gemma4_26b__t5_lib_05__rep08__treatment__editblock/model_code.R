# ... (previous code)

# Block 2 updated: Included x2 in the model
m <- lm(y ~ x1 + x2, data = d)

# ... (intermediate code)

# Block 25 updated: Changed variance to standard deviation for proper standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (intermediate code)

# Block 48 updated: Added na.rm = TRUE to handle NAs in x3
mu_x3 <- mean(d$x3, na.rm = TRUE)

# ... (intermediate code)

# Block 50 updated: Changed variance to standard deviation for proper standardization
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (rest of the code)
