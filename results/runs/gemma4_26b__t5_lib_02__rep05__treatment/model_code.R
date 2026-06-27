# ... (previous code remains unchanged)

# Block 29 (formerly line 247)
# Updated to use threshold 1 instead of 0
cnt <- sum(d$x1 > 1) 

# ... (intermediate code remains unchanged)

# Block 41 (formerly line 347)
# Updated to include na.rm = TRUE to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... (intermediate code remains unchanged)

# Block 44 (formerly line 377)
# Updated to use threshold 1 instead of 0
cnt <- sum(d$x1 > 1)

# ... (intermediate code remains unchanged)

# Block 47 (formerly line 407)
# Updated to use mean instead of median for group statistics
gm <- tapply(d$y, d$g, mean)

# ... (rest of the code remains unchanged)
