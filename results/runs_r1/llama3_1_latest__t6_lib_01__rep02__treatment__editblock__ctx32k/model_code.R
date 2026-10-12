<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 35]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 48]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)            # [block 71]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 79]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 87]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
