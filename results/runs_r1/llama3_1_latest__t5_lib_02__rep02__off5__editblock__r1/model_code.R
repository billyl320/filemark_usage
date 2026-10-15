<<<<<<< analyze_block_30
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)                 # [block 30]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 30]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_30

<<<<<<< analyze_block_41
# average of x3, which contains missing values
mu <- mean(d$x3)                     # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_41

<<<<<<< analyze_block_45
# how many observations have x1 greater than 0
cnt <- sum(d$x1 > 0)                 # [block 45]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 45]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_45

<<<<<<< analyze_block_47
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, median)       # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_47
