<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3) 
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< SEARCH
mu <- mean(d$x3) 
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)
