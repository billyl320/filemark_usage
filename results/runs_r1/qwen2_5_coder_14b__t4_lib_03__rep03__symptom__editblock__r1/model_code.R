<<<<<<< SEARCH
mu <- mean(d$x3)                     
=======
mu <- mean(d$x3, na.rm = TRUE)       
>>>>>>> REPLACE

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       
=======
gm <- tapply(d$y, d$g, mean)         
>>>>>>> REPLACE

<<<<<<< SEARCH
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) 
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  
>>>>>>> REPLACE
