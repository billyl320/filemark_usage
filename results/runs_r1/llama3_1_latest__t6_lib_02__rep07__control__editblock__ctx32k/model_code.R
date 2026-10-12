<<<<<<< analyze_block_2
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 2]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 2]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_2

<<<<<<< analyze_block_4
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)                 # [block 4]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 4]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_4

<<<<<<< analyze_block_9
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)                 # [block 9]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 9]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_9

<<<<<<< analyze_block_47
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, median)       # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_47

<<<<<<< analyze_block_61
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 61]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 61]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_61
