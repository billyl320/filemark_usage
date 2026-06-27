# ... (previous blocks 1-34)

# Block 35 (Updated to use threshold 1 instead of 0)
# ...
cnt <- sum(d$x1 > 1) 
# ...

# ... (blocks 36-47)

# Block 48 (Updated to use mean instead of median)
# ...
gm <- tapply(d$y, d$g, mean)
# ...

# ... (blocks 49-70)

# Block 71 (Updated to include x2 in the model)
# ...
m <- lm(y ~ x1 + x2, data = d)
# ...

# ... (blocks 72-78)

# Block 79 (Updated to divide by sd instead of var)
# ...
z <- (x - mean(x)) / sd(x)
# ...

# ... (blocks 80-86)

# Block 87 (Updated to include na.rm = TRUE)
# ...
mu <- mean(d$x3, na.rm = TRUE)
# ...

# ... (remaining blocks 88-95)
