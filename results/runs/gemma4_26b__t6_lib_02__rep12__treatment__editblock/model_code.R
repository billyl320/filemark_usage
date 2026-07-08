# ... (previous code remains unchanged)

# Updated block for block 20 (Line 304)
# Change: Included x2 in the linear model
m <- lm(y ~ x1 + x2, data = d) 

# ... (intermediate code remains unchanged)

# Updated block for block 29 (Line 377)
# Change: Corrected threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (intermediate code remains unchanged)

# Updated block for block 47 (Line 457)
# Change: Switched from median to mean for group summaries
gm <- tapply(d$y, d$g, mean)

# ... (intermediate code remains unchanged)

# Updated block for block 61 (Line 534)
# Change: Added na.rm = TRUE to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... (rest of the code remains unchanged)
