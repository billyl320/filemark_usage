<<<<<<< SEARCH
res_29 <- analyze_block_29(d)
=======
cnt <- sum(d$x1 > 1)                 # [block 29]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
res_41 <- analyze_block_41(d)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< SEARCH
res_44 <- analyze_block_44(d)
=======
cnt <- sum(d$x1 > 1)                 # [block 44]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
res_47 <- analyze_block_47(d)
=======
gm <- tapply(d$y, d$g, mean)         # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE
