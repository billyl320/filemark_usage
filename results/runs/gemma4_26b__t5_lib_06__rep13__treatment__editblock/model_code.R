# --- Updated Blocks ---

# Block 1 (Line 24)
# Updated to include x2 in the model
m <- lm(y ~ x1 + x2, data = d)

# Block 2 (Line 177)
# Updated threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# Block 3 (Line 242)
# Updated from median to mean for group summaries
gm <- tapply(d$y, d$g, mean)

# Block 4 (Line 314)
# Updated to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# --- End of Updates ---
