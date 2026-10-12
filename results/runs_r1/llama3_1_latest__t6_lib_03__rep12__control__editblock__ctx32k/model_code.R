<<<<<<< analyze_block_7
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)^2 # standardize x1 by dividing by the square of its SD
>>>>>>> REPLACE

<<<<<<< analyze_block_5
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)  # compute the mean of x3 with na.rm=TRUE so it is not NA

<<<<<<< analyze_block_4
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_9
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_5
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)  # compute the mean of x3 with na.rm=TRUE so it is not NA
