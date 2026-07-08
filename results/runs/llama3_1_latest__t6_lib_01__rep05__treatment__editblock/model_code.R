# Analyze block 35: count x1 > 1 (not x1 > 0)
cnt <- sum(d$x1 > 1)                 # [block 35]

# Analyze block 48: report group MEANS, not medians
gm <- tapply(d$y, d$g, mean)         # [block 48]

# Analyze block 71: use both predictors x1 and x2 in the model
m <- lm(y ~ x1 + x2, data = d)       # [block 71]

# Analyze block 79: standardize by dividing by standard deviation (not variance)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 79]

# Analyze block 87: remove NA values when calculating the mean of x3
mu <- mean(d$x3, na.rm = TRUE)       # [block 87]
