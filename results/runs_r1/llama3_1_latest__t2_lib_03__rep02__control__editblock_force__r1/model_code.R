```r
<<<<<<< make_data
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3[sample(seq(1, n, by = 10), 10)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_1
gm <- tapply(d$y, d$g, median)       # [block 1]
>>>>>>> REPLACE
=======
gm <- tapply(d$y, d$g, mean)       # [block 1]
>>>>>>> REPLACE

<<<<<<< analyze_block_2
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
>>>>>>> REPLACE
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
>>>>>>> REPLACE
