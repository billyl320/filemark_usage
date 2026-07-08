# ... (lines 1-29)

# Updated Block for Block 20 (Line 30)
# Fixed threshold from 0 to 1
cnt <- sum(d$x1 > 1) 

# ... (lines 32-44)

# Updated Block for Block 37 (Line 45)
# Added na.rm = TRUE to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... (lines 48-64)

# Updated Block for Block 59 (Line 65)
# Changed division from variance (var) to standard deviation (sd)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

# ... (lines 68-71)

# Updated Block for Block 65 (Line 72)
# Fixed threshold from 0 to 1
cnt <- sum(d$x1 > 1)

# ... (lines 74-87)

# Updated Block for Block 92 (Line 88)
# Added na.rm = TRUE to handle NAs in x3
mu <- mean(d$x3, na.rm = TRUE)

# ... (rest of the script)
