<<<<<<< SEARCH
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 29]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 44]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)         # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE
