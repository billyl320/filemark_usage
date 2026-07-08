<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, mean=5, sd=2)
x3[sample(seq(1, n, by = 10), replace=F)] <- NA            # inject missingness
>>>>>>> make_data

<<<<<<< analyze_block_1
z <- (d$x1 - mean(d$x1)) / var(d$x1) 
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_1

<<<<<<< analyze_block_5
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> analyze_block_5

<<<<<<< analyze_block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1) 
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> analyze_block_11

<<<<<<< analyze_block_13
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> analyze_block_13
