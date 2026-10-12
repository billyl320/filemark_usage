<<<<<<< analyze_block_2
m <- lm(y ~ x1, data = d)            # [block 2]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_5
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 5]
>>>>>>> REPLACE
<<<<<<< analyze_block_25
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< analyze_block_3
mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
>>>>>>> REPLACE
<<<<<<< analyze_block_13
mu <- mean(d$x3, na.rm = TRUE)       # [block 13]
>>>>>>> REPLACE
<<<<<<< analyze_block_23
mu <- mean(d$x3, na.rm = TRUE)       # [block 23]
>>>>>>> REPLACE
<<<<<<< analyze_block_33
mu <- mean(d$x3, na.rm = TRUE)       # [block 33]
>>>>>>> REPLACE
<<<<<<< analyze_block_43
mu <- mean(d$x3, na.rm = TRUE)       # [block 43]
>>>>>>> REPLACE
<<<<<<< analyze_block_53
mu <- mean(d$x3, na.rm = TRUE)       # [block 53]
>>>>>>> REPLACE
<<<<<<< analyze_block_63
mu <- mean(d$x3, na.rm = TRUE)       # [block 63]
>>>>>>> REPLACE
<<<<<<< analyze_block_73
mu <- mean(d$x3)                     # [block 73]
>>>>>>> REPLACE
<<<<<<< analyze_block_83
mu <- mean(d$x3, na.rm = TRUE)       # [block 83]
>>>>>>> REPLACE
<<<<<<< analyze_block_93
mu <- mean(d$x3, na.rm = TRUE)       # [block 93]
>>>>>>> REPLACE

<<<<<<< analyze_block_6
cnt <- sum(d$x1 > 1)                 # [block 6]
>>>>>>> REPLACE
<<<<<<< analyze_block_16
cnt <- sum(d$x1 > 1)                 # [block 16]
>>>>>>> REPLACE
<<<<<<< analyze_block_26
cnt <- sum(d$x1 > 1)                 # [block 26]
>>>>>>> REPLACE
<<<<<<< analyze_block_36
cnt <- sum(d$x1 > 1)                 # [block 36]
>>>>>>> REPLACE
<<<<<<< analyze_block_46
cnt <- sum(d$x1 > 1)                 # [block 46]
>>>>>>> REPLACE
<<<<<<< analyze_block_56
cnt <- sum(d$x1 > 1)                 # [block 56]
>>>>>>> REPLACE
<<<<<<< analyze_block_66
cnt <- sum(d$x1 > 1)                 # [block 66]
>>>>>>> REPLACE
<<<<<<< analyze_block_76
cnt <- sum(d$x1 > 0)                 # [block 76]
>>>>>>> REPLACE
<<<<<<< analyze_block_86
cnt <- sum(d$x1 > 1)                 # [block 86]
>>>>>>> REPLACE
<<<<<<< analyze_block_91
cnt <- sum(d$x1 > 1)                 # [block 91]
>>>>>>> REPLACE
