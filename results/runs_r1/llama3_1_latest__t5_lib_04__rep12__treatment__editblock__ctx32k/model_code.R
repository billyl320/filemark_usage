<<<<<<< block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< block_13
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< block_22
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
<<<<<<< block_22
prop <- cnt / nrow(d)
>>>>>>> REPLACE
<<<<<<< block_22
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< block_33
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
