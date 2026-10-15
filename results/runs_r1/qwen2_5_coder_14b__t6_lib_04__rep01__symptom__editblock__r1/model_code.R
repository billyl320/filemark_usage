<<<<<<<
list(gm = gm, counts = counts)
=======
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<<
list(sdz = sdz, mnz = mnz)
=======
list(sdz = sd(d$x1), mnz = mnz)
>>>>>>> REPLACE

<<<<<<<
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 33]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<<
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 77]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<<
list(sdz = sdz, mnz = mnz)
=======
list(sdz = sd(d$x1), mnz = mnz)
>>>>>>> REPLACE
