# ... (previous code remains unchanged)

# Block 11 update: Corrected standardization to use sd() instead of var()
# ...
res_11 <- (d$x1 - mean(d$x1)) / sd(d$x1) 
# ...

# Block 13 update: Included x2 in the model
res_13 <- lm(y ~ x1 + x2, data = d)
# ...

# Block 22 update: Corrected threshold from 0 to 1
res_22 <- sum(d$x1 > 1)
# ...

# Block 33 update: Included x2 in the model
res_33 <- lm(y ~ x1 + x2, data = d)
# ...

# ... (rest of the code remains unchanged)
