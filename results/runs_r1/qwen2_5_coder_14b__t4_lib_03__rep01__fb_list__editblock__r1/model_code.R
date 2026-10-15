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
m <- lm(y ~ x1, data = d)            
=======
m <- lm(y ~ x1 + x2, data = d)       
>>>>>>> REPLACE

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) 
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  
>>>>>>> REPLACE
