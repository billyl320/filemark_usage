<<<<<<< 
mu <- mean(d$x3)                     
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< 
list(mu = mu, sdv = sdv, rng = rng)
=======
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< 
cnt <- sum(d$x1 > 0)                 
=======
cnt <- sum(d$x1 > 1)                 
>>>>>>> REPLACE

<<<<<<< 
list(cnt = cnt, prop = prop)
=======
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
