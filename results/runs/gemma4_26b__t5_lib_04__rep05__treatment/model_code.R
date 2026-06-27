# seed.R

# ... (previous code remains unchanged)

# [Block 11 updated]
# Standardizing using standard deviation instead of variance
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (intermediate code remains unchanged)

# [Block 13 updated]
# Including x2 in the model
m <- lm(y ~ x1 + x2, data = d)

# ... (intermediate code remains unchanged)

# [Block 22 updated]
# Correcting threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (intermediate code remains unchanged)

# [Block 33 updated]
# Including x2 in the model
m <- lm(y ~ x1 + x2, data = d)

# ... (rest of the script remains unchanged)
