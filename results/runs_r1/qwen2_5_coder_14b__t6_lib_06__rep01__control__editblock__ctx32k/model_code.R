<<<<<<< 
cnt <- sum(d$x1 > 0)                 
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< 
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

<<<<<<< 
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< 
cnt <- sum(d$x1 > 0)                 
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< 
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
