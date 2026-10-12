<<<<<<< SEARCH
m <- lm(y ~ x1 + x2, data = d)       # [block 7]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 7 corrected]
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25 corrected]
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 48]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 48 corrected]
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50 corrected]
>>>>>>> REPLACE
