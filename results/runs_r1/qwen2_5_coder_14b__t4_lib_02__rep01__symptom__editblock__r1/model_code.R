<<<<<<< 
list(cnt = cnt, prop = prop)
=======
list(cnt = sum(d$x1 > 1), prop = cnt / nrow(d))
>>>>>>> REPLACE

<<<<<<< 
gm <- tapply(d$y, d$g, median)       
=======
gm <- tapply(d$y, d$g, mean)         
>>>>>>> REPLACE

<<<<<<< 
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< 
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE
