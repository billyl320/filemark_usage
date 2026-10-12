```r
<<<<<<< analyze_block_7
m <- lm(y ~ x1, data = d)            # [block 7]
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< analyze_block_5
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
>>>>>>> REPLACE
<<<<<<< analyze_block_25
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_3
mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
>>>>>>> REPLACE
<<<<<<< analyze_block_13
mu <- mean(d$x3, na.rm = TRUE)       # [block 13]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_21
cnt <- sum(d$x1 > 1)                 # [block 21]
>>>>>>> REPLACE
<<<<<<< analyze_block_31
cnt <- sum(d$x1 > 1)                 # [block 31]
=======
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE

<<<<<<< analyze_block_40
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 40]
>>>>>>> REPLACE
<<<<<<< analyze_block_55
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 55]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_50
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
>>>>>>> REPLACE
<<<<<<< analyze_block_65
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 65]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_73
mu <- mean(d$x3)                     # [block 73]
>>>>>>> REPLACE
<<<<<<< analyze_block_83
mu <- mean(d$x3, na.rm = TRUE)       # [block 83]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_91
cnt <- sum(d$x1 > 1)                 # [block 91]
>>>>>>> REPLACE
<<<<<<< analyze_block_95
cnt <- sum(d$x1 > 1)                 # [block 95]
=======
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
