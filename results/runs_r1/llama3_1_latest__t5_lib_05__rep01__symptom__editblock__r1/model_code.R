>>>>>>> [block 2]
lm(y ~ x1 + x2, data = d)

<<<<<<< [block 5]
(z <- (d$x1 - mean(d$x1)) / var(d$x1))
=======
(z <- (d$x1 - mean(d$x1)) / sd(d$x1))
>>>>>>> REPLACE

<<<<<<< [block 8]
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< [block 40]
(list(sdz = sdz, mnz = mnz))
>>>>>>> REPLACE
(list(sdz = sdz, mnz = (d$x1 - mean(d$x1)) / sd(d$x1)))
