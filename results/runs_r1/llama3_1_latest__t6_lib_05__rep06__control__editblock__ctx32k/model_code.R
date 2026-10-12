# [block 2]
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)

# [block 5]
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)

# [block 25]
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz <- sd(z)
mnz <- mean(z)

# [block 13]
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)

# [block 21]
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
