# Original line
mu <- mean(d$x3)                     # [block 5]

# Updated line
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
