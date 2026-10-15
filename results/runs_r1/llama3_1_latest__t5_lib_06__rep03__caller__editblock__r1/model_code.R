<<<<<<< analyze_block_1
m <- lm(y ~ x1, data = d)            # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< res_20
res_20 <- analyze_block_10(d)
>>>>>>> REPLACE
res_20 <- analyze_block_5(d)

<<<<<<< analyze_block_28
gm <- tapply(d$y, d$g, median)       # [block 28]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< res_37
mu <- mean(d$x3)                     # [block 37]
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)
