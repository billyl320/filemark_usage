<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)            
=======
m <- lm(y ~ x1 + x2, data = d)       
>>>>>>> REPLACE

<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)            
=======
m <- lm(y ~ x1 + x2, data = d)       
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
