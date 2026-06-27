# ... [Lines 1-199 remain unchanged]

# Updated block 20 to include x2
m <- lm(y ~ x1 + x2, data = d)      # [Line 200]

# ... [Lines 201-218 remain unchanged]

# Updated block 29 to use threshold 1
cnt <- sum(d$x1 > 1)                 # [Line 219]

# ... [Lines 220-236 remain unchanged]

# Updated block 39 to use threshold 1
cnt <- sum(d$x1 > 1)                 # [Line 237]

# ... [Lines 238-253 remain unchanged]

# Updated block 47 to use mean instead of median
m <- mean(d$x1)                      # [Line 254]

# ... [Lines 255-272 remain unchanged]

# Updated block 61 to handle NAs
mu <- mean(d$x1, na.rm = TRUE)       # [Line 273]

# ... [Lines 274-end remain unchanged]
