# seed.R

# ... [Previous code remains unchanged] ...

# block 11
# Updated to use sd() instead of var() for correct standardization
z <- (x - mean(x)) / sd(x)

# ... [Intermediate code remains unchanged] ...

# block 13
# Updated to include x2 in the linear model
m <- lm(y ~ x1 + x2)

# ... [Intermediate code remains unchanged] ...

# block 22
# Updated threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... [Intermediate code remains unchanged] ...

# block 33
# Updated to include x2 in the linear model
m <- lm(y ~ x1 + x2)

# ... [Remaining code remains unchanged] ...
