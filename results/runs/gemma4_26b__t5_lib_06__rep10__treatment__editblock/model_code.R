# ... [Previous code remains unchanged] ...

# Block 1 (Line 24)
# Updated to include x2 in the model
m <- lm(y ~ x1 + x2, data = d)

# ... [Intermediate code remains unchanged] ...

# Block 20 (Line 177)
# Updated threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... [Intermediate code remains unchanged] ...

# Block 28 (Line 242)
# Updated from median to mean
gm <- tapply(d$y, d$g, mean)

# ... [Remaining code remains unchanged] ...
