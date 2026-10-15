<<<<<<< analyze_block_29
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 29]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 29]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_29

<<<<<<< res_41
res_41 <- analyze_block_41(d)
=======
res_41 <- analyze_block_41(d)
mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> res_41

<<<<<<< analyze_block_44
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 44]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 44]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_44

<<<<<<< res_47
res_47 <- analyze_block_47(d)
gm <- tapply(d$y, d$g, mean)         # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
res_47 <- analyze_block_47(d)
gm <- tapply(d$y, d$g, median)       # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> res_47
