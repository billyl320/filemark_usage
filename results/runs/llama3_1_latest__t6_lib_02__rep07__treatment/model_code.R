# Block 20: lm(y ~ x1 + x2, data = d)
m <- lm(y ~ x1 + x2, data = d)            # [block 20]

# Block 29: sum(d$x1 > 1)
cnt <- sum(d$x1 > 1)                 # [block 29]

# Block 39: sum(d$x1 > 1)
cnt <- sum(d$x1 > 1)                 # [block 39]

# Block 47: tapply(d$y, d$g, mean)
gm <- tapply(d$y, d$g, mean)       # [block 47]

# Block 61: mean(d$x3, na.rm = TRUE)
mu <- mean(d$x3, na.rm = TRUE)                     # [block 61]
