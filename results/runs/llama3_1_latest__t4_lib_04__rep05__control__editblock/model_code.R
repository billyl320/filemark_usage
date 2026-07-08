<<<<<<< analyze_block_1
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
gm <- tapply(d$y, d$g, median)
counts <- table(d$g)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_6
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_8
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1, data = d)

