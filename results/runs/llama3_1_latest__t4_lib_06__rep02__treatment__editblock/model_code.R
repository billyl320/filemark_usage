<<<<<<< BLOCK1
m <- lm(y ~ x1, data = d)            # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< BLOCK5
cnt <- sum(d$x1 > 0)                 # [block 5]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< BLOCK6
m <- lm(y ~ x1, data = d)            # [block 6]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< BLOCK7
mu <- mean(d$x3)                     # [block 7]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
