# ---- driver ----
set.seed(42)
d <- make_data()

# Replace line 161 with:
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]

# Replace line 186 with:
mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]

# Replace line 496 with:
m <- lm(y ~ x1 + x2, data = d)            # [block 44]

# Replace line 856 with:
m <- lm(y ~ x1 + x2, data = d)            # [block 89]

# Replace line 906 with:
mu <- mean(d$x3, na.rm = TRUE)                     # [block 95]
