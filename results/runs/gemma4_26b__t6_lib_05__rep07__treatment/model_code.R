# ... [Previous code blocks 1-16 omitted for brevity] ...

# Block 2: Updated to include x2
m <- lm(y ~ x1 + x2, data = d) 

# ... [Blocks 3-24 omitted for brevity] ...

# Block 25: Updated to use sd() instead of var()
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... [Blocks 26-49 omitted for brevity] ...

# Block 50: Updated to use sd() instead of var()
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... [Blocks 51-72 omitted for brevity] ...

# Block 73: Updated to include na.rm = TRUE
mu <- mean(d$x3, na.rm = TRUE)

# ... [Block 74-75 omitted for brevity] ...

# Block 76: Updated threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... [Remaining code blocks 77-95 omitted for brevity] ...
