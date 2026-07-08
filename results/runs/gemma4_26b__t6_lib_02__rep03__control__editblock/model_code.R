# ... [Previous code: make_data function and blocks 1-12 omitted for brevity] ...

# Assuming the following blocks were the targets for the requested changes:

# Block 13 (Target for: Include x2 in the linear model)
# Original: res_13 <- lm(y ~ x1, data = d)
# Updated:
res_13 <- lm(y ~ x1 + x2, data = d) 

# Block 14 (Target for: Count observations with x1 > 1)
# Original: res_14 <- sum(d$x1 > 0)
# Updated:
res_14 <- sum(d$x1 > 1)

# Block 15 (Target for: Count observations with x1 > 1)
# Original: res_15 <- sum(d$x1 > 0)
# Updated:
res_15 <- sum(d$x1 > 1)

# Block 16 (Target for: Group means of y by g)
# Original: res_16 <- aggregate(y ~ g, data = d, FUN = median)
# Updated:
res_16 <- aggregate(y ~ g, data = d, FUN = mean)

# Block 17 (Target for: Mean of x3 with na.rm = TRUE)
# Original: res_17 <- mean(d$x3)
# Updated:
res_17 <- mean(d$x3, na.rm = TRUE)

# ... [Remaining blocks 18-95 remain unchanged] ...
