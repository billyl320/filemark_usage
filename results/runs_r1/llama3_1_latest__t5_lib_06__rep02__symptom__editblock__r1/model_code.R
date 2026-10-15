<<<<<<< [block 1]
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< [block 20]
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< [block 28]
gm <- tapply(d$y, d$g, median)
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< [block 37]
mu <- mean(d$x3)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
