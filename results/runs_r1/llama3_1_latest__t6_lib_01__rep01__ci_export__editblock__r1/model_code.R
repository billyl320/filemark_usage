# --- edit block 1 ---
cnt <- sum(d$x1 > 1)                 # [block 35]
>>>>>>> REPLACE

# --- edit block 2 ---
gm <- tapply(d$y, d$g, mean)         # [block 48]
>>>>>>> REPLACE

# --- edit block 3 ---
m <- lm(y ~ x1 + x2, data = d)       # [block 71]
>>>>>>> REPLACE

# --- edit block 4 ---
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 79]
>>>>>>> REPLACE

# --- edit block 5 ---
mu <- mean(d$x3, na.rm = TRUE)       # [block 87]
>>>>>>> REPLACE
