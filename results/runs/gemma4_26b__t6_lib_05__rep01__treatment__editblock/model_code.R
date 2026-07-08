# ... (previous code remains unchanged)

# Block 2 updated to include x2
# [Previous code for block 1]
m <- lm(y ~ x1 + x2, data = d) # Updated from y ~ x1
# [Remaining code for block 2]

# ... (intermediate code remains unchanged)

# Block 25 updated to use sd() instead of var()
# [Previous code for block 24]
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Updated from var()
# [Remaining code for block 25]

# ... (intermediate code remains unchanged)

# Block 50 updated to use sd() instead of var()
# [Previous code for block 49]
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Updated from var()
# [Remaining code for block 50]

# ... (intermediate code remains unchanged)

# Block 73 updated to handle NAs in x3
# [Previous code for block 72]
mu <- mean(d$x3, na.rm = TRUE) # Updated from mean(d$x3)
# [Remaining code for block 73]

# ... (intermediate code remains unchanged)

# Block 76 updated to use threshold 1 instead of 0
# [Previous code for block 75]
cnt <- sum(d$x1 > 1) # Updated from d$x1 > 0
# [Remaining code for block 76]

# ... (rest of the script remains unchanged)
