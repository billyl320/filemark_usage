# ... (previous code remains unchanged)

# Updated block 29 (formerly line 247)
# Fixed threshold from 0 to 1
cnt <- sum(d$x1 > 1) 

# ... (intermediate code remains unchanged)

# Updated block 41 (formerly line 347)
# Added na.rm = TRUE to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... (intermediate code remains unchanged)

# Updated block 44 (formerly line 377)
# Fixed threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (intermediate code remains unchanged)

# Updated block 47 (formerly line 407)
# Changed median to mean as per requirements
gm <- tapply(d$y, d$g, mean)

# ... (rest of the code remains unchanged)
