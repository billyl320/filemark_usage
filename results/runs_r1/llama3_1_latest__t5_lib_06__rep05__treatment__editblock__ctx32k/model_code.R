<<<<<<< analyze_block_1
m <- lm(y ~ x1, data = d)            # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

|||||| analyze_block_20
cnt <- sum(d$x1 > 0)                 # [block 20]
||
|||||
<<< analyze_block_20
cnt <- sum(d$x1 > 0)                 # [block 20]
||
|||||
>>> analyze_block_20
cnt <- sum(d$x1 > 1)

|||||| analyze_block_28
gm <- tapply(d$y, d$g, median)       # [block 28]
||
|||||
<<< analyze_block_28
gm <- tapply(d$y, d$g, median)       # [block 28]
||
|||||
>>> analyze_block_28
gm <- tapply(d$y, d$g, mean)

|||||| analyze_block_37
mu <- mean(d$x3)                     # [block 37]
||
|||||
<<< analyze_block_37
mu <- mean(d$x3)
||
|||||
>>> analyze_block_37
mu <- mean(d$x3, na.rm = TRUE)
