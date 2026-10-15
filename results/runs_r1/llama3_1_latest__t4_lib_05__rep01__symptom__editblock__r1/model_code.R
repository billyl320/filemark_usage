>>>>>>> [block 2]
lm(y ~ x1 + x2, data = d)            # [block 2]

<<<<<<< [block 4]
gm <- tapply(d$y, d$g, mean)
=======
gm <- tapply(d$y, d$g, mean)         # [block 4]
>>>>>>> REPLACE

<<<<<<< [block 7]
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< [block 11]
sum(d$x1 > 0)
=======
cnt <- sum(d$x1 > 1)                 # [block 16]
>>>>>>> REPLACE
