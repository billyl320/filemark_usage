<<<<<<< make_data
x3 <- rnorm(n)
=======
x3 <- rnorm(n, 5, 2)
>>>>>>> REPLACE

<<<<<<< analyze_block_1
gm <- tapply(d$y, d$g, mean)         # [block 1]
=======
gm <- tapply(d$y, d$g, mean)         # [block 1]
>>>>>>> REPLACE

<<<<<<< analyze_block_2
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 2]
>>>>>>> REPLACE

<<<<<<< analyze_block_4
m <- lm(y ~ x1, data = d)            # [block 4]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 4]
>>>>>>> REPLACE

<<<<<<< analyze_block_9
m <- lm(y ~ x1, data = d)            # [block 9]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 9]
>>>>>>> REPLACE

<<<<<<< analyze_block_15
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_20
mu <- mean(d$x3)                     # [block 20]
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_29
m <- lm(y ~ x1, data = d)            # [block 29]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 29]
>>>>>>> REPLACE

<<<<<<< analyze_block_34
m <- lm(y ~ x1, data = d)            # [block 34]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_39
m <- lm(y ~ x1, data = d)            # [block 39]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_44
m <- lm(y ~ x1, data = d)            # [block 44]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_49
m <- lm(y ~ x1, data = d)            # [block 49]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_54
m <- lm(y ~ x1, data = d)            # [block 54]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_59
m <- lm(y ~ x1, data = d)            # [block 59]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_64
m <- lm(y ~ x1, data = d)            # [block 64]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_69
m <- lm(y ~ x1, data = d)            # [block 69]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_74
m <- lm(y ~ x1, data = d)            # [block 74]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_79
m <- lm(y ~ x1, data = d)            # [block 79]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_84
m <- lm(y ~ x1, data = d)            # [block 84]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_89
m <- lm(y ~ x1, data = d)            # [block 89]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_94
m <- lm(y ~ x1, data = d)            # [block 94]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)
