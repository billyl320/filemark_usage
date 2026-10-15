>>>>>>> SEARCH
gm <- tapply(d$y, d$g, mean)       # [block 3]
<<<<<<< REPLACE
gm <- tapply(d$y, d$g, mean)
=======
gm <- tapply(d$y, d$g, median)
>>>>>>> REPLACE

>>>>>>> SEARCH
res_7 <- analyze_block_7(d)
<<<<<<< REPLACE
mu <- mean(d$x3)                     # [block 7]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
>>>>>>> REPLACE

>>>>>>> SEARCH
res_15 <- analyze_block_15(d)
<<<<<<< REPLACE
cnt <- sum(d$x1 > 0)                 # [block 15]
>>>>>>> REPLACE
<<<<<<<<< REPLACE
cnt <- sum(d$x1 > 1)                 # [block 15]
>>>>>>>> REPLACE

<<<<<<< SEARCH
res_16 <- analyze_block_16(d)
=======
m <- lm(y ~ x1, data = d)            # [block 16]
>>>>>>> REPLACE
<<<<<<<< REPLACE
m <- lm(y ~ x1 + x2, data = d)       # [block 16]
