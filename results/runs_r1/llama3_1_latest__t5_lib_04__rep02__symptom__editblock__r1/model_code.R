<<<<<<< block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< block_13
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< block_22
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< block_33
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< block_38
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
# no change

<<<<<<< block_43
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
# no change

<<<<<<< block_53
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
# no change
