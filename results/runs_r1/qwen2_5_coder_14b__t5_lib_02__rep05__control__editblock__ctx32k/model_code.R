<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 29]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)                 # [block 29]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 44]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)                 # [block 44]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)         # [block 47]
counts <- table(d$g)
list(gm = gm, counts = counts)
