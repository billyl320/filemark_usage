# ... (previous code remains unchanged)

# Block 11 updated: Corrected standardization to use sd() instead of var()
# z = (x - mean) / sd
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (intermediate code remains unchanged)

# Block 13 updated: Included x2 in the model
m <- lm(d$y ~ d$x1 + d$x2)

# ... (intermediate code remains/updated)

# Block 22 updated: Corrected threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (intermediate code remains/updated)

# Block 33 updated: Included x2 in the model
m <- lm(d$y ~ d$x1 + d$x2)

# ... (rest of the code remains unchanged)
