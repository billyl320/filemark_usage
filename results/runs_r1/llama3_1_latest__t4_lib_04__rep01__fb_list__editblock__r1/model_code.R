<<<<<<< [block 6]
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

|||||| [block 5]
gm <- tapply(d$y, d$g, median)
>>>>>>> REPLACE
|||||| 
<<<<<<< [block 5]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

|||||| [block 13]
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
|||||| 
<<<<<<< [block 18]
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
