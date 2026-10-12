<<<<<<< analyze_block_10
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< analyze_block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
<<<<<<< analyze_block_5
counts <- table(d$g)
>>>>>>> REPLACE

<<<<<<< analyze_block_32
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
<<<<<<< analyze_block_21
sdz <- sd(z)
>>>>>>> REPLACE

<<<<<<< analyze_block_33
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
