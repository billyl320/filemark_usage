# Block 11 (Requirement 1: Include x2)
res_11 <- lm(y ~ x1 + x2, data = d) 

# Block 12 (Requirement 2: x1 > 1)
res_12 <- sum(d$x1 > 1) 

# Block 13 (Requirement 3: mean, not median)
res_13 <- tapply(d$y, d$g, mean) 

# Block 14 (Requirement 4: na.rm = TRUE)
res_14 <- mean(d$x3, na.rm = TRUE) 
