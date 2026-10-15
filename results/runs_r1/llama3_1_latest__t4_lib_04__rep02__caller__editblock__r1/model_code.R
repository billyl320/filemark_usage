<<<<<<< analyze_block_1
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_1

<<<<<<< res_5
res_5 <- analyze_block_5(d)
=======
res_5 <- list(gm = tapply(d$y, d$g, mean), counts = table(d$g))
>>>>>>> res_5

<<<<<<< analyze_block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_11

<<<<<<< res_13
m <- lm(y ~ x1, data = d)
>>>>>>> res_13
m <- lm(y ~ x1 + x2, data = d)
