# Analyze block 35
cnt <- sum(d$x1 > 1)                 # [block 35]

# Analyze block 48
gm <- tapply(d$y, d$g, mean)         # [block 48]

# Analyze block 71
m <- lm(y ~ x1 + x2, data = d)       # [block 71]

# Analyze block 79
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]

# Analyze block 87
mu <- mean(d$x3, na.rm = TRUE)       # [block 87]
