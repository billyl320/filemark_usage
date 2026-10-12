<<<<<<< [block 6]
m <- lm(y ~ x1 + x2, data = d)
=======
m <- lm(y ~ x1 + x2, data = d) # added x2 to the model
>>>>>>> REPLACE

<<<<<<< [block 5]
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< [block 3]
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean) # changed to mean

<<<<<<< [block 4]
mu <- mean(d$x3)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE) # added na.rm = TRUE
