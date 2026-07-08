# Before:
# model <- lm(y ~ x1, data = d)

# After:
model <- lm(y ~ x1 + x2, data = d)
