# Block 35: count x1 > 1 (not x1 > 0)
cnt <- sum(d$x1 > 1)                 # [block 35]

# Block 48: report group MEANS, not medians
gm <- tapply(d$y, d$g, mean)         # [block 48]

# Block 71: use both predictors x1 and x2
m <- lm(y ~ x1 + x2, data = d)       # [block 71]

# Block 79: standardize by dividing by the standard deviation
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 79]

# Block 87: handle NA in x3
mu <- mean(d$x3, na.rm = TRUE)       # [block 87]
