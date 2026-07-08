# ... (previous code)

# Block 2 update: Include x2 in the model
# [Previous code for block 1]
# ...
m <- lm(y ~ x1 + x2, data = d) # Updated from lm(y ~ x1, data = d)
# [Remaining code for block 2]

# ... (intermediate blocks)

# Block 25 update: Use sd() instead of var() for standardization
# [Previous code for block 24]
# ...
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Updated from var(d$x1)
# [Remaining code for block 25]

# ... (intermediate blocks)

# Block 50 update: Use sd() instead of var() for standardization
# [Previous code for block 49]
# ...
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Updated from var(d$x1)
# [Remaining code for block 50]

# ... (intermediate blocks)

# Block 73 update: Add na.rm = TRUE to handle NAs in x3
# [Previous code for block 72]
# ...
mu <- mean(d$x3, na.rm = TRUE) # Updated from mean(d$x3)
# [Remaining code for block 73]

# ... (intermediate blocks)

# Block 76 update: Correct threshold from 0 to 1
# [Previous code for block 75]
# ...
cnt <- sum(d$x1 > 1) # Updated from sum(d$x1 > 0)
# [Remaining code for block 76]

# ... (rest of the script)
