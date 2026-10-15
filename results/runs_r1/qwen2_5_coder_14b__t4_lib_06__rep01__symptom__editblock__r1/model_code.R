<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)            # [block 1]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 1]
>>>>>>> REPLACE

<<<<<<< SEARCH
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 5]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)            # [block 6]
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 6]
>>>>>>> REPLACE

<<<<<<< SEARCH
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
