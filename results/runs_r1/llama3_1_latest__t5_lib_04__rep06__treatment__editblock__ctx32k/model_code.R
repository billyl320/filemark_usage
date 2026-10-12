<<<<<<< analyze_block_11
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE
analyze_block_13
m <- lm(y ~ x1, data = d)            # [block 13]
<<<<<<<
m <- lm(y ~ x2 + x3, data = d)        # [block 13]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
analyze_block_22
cnt <- sum(d$x1 > 0)                 # [block 22]
<<<<<<<
cnt <- sum(d$x1 > 1)                 # [block 22]
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE
analyze_block_33
m <- lm(y ~ x1, data = d)            # [block 33]
<<<<<<<
m <- lm(y ~ x2 + x3, data = d)        # [block 33]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
