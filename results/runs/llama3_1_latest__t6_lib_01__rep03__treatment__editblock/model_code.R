# analyze_block_35
cnt <- sum(d$x1 > 1)                 # [block 35]

# analyze_block_48
gm <- tapply(d$y, d$g, mean)         # [block 48]

# analyze_block_71
m <- lm(y ~ x1 + x2, data = d)       # [block 71]

# analyze_block_79
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 79]

# analyze_block_87
mu <- mean(d$x3, na.rm = TRUE)       # [block 87]
