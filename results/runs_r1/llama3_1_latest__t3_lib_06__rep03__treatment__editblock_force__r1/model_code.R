<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)            # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

|||||||
gm <- tapply(d$y, d$g, median)       # [block 3]
<<<<<<< SEARCH
tapply(d$y, d$g, mean)
|||||||
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 4]
<<<<<<< SEARCH
(sd(d$x1))
|||||||
cnt <- sum(d$x1 > 1)                 # [block 5]
<<<<<<< SEARCH
prop <- cnt / nrow(d)
|||||||
prop <- cnt / nrow(d)
>>>>>>> REPLACE
