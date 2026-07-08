# Analyze block 5
gm <- tapply(d$y, d$g, mean)       # [block 5]

# Analyze block 11 and analyze_block_86
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 86]

# Analyze block 33
m <- lm(y ~ x1 + x2, data = d)            # [block 33]

# Analyze block 77
cnt <- sum(d$x1 > 1)                 # [block 77]
