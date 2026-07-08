```r
<<<<<<< analyze_block_5
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_6
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_8
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d) 

<<<<<<< analyze_block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
m <- lm(y ~ x2, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1, data = d)
