<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 7]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
>>>>>>> REPLACE

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 15]
=======
cnt <- sum(d$x1 > 1)                 # [block 15]
>>>>>>> REPLACE

<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)            # [block 16]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 16]
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 3]
=======
gm <- tapply(d$y, d$g, mean)         # [block 3]
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 8]
=======
gm <- tapply(d$y, d$g, mean)         # [block 8]
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 13]
=======
gm <- tapply(d$y, d$g, mean)         # [block 13]
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 18]
=======
gm <- tapply(d$y, d$g, mean)         # [block 18]
>>>>>>> REPLACE

<<<<<<< SEARCH
m <- lm(y ~ x1 + x2, data = d)       # [block 6]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 6]
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 7]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 8]
=======
gm <- tapply(d$y, d$g, mean)         # [block 8]
>>>>>>> REPLACE

<<<<<<< SEARCH
m <- lm(y ~ x1 + x2, data = d)       # [block 11]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 11]
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 17]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 17]
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 18]
=======
gm <- tapply(d$y, d$g, mean)         # [block 18]
>>>>>>> REPLACE
