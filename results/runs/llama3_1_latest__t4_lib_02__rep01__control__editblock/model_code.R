<<<<<<< [block 9]
cnt <- sum(d$x1 > 0)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> [block 9 - corrected]

<<<<<<< [block 12]
gm <- tapply(d$y, d$g, median)
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> [block 12 - changed to mean]

<<<<<<< [block 13]
z <- (d$x1 - mean(d$x1)) / var(d$x1)
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> [block 13 - changed to divide by sd(x1)]

<<<<<<< [block 15]
m <- lm(y ~ x2 + x3, data = d) # added x2 and x3
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> [block 15 - added x2 and x3 to linear model]
