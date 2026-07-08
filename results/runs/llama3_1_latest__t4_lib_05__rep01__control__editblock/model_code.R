>>>>>>> [block 7]
lm(y ~ x1 + x2, data = d)

<<<<<<< [block 9]
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)

<<<<<<< [block 11]
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
