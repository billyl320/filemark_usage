<<<<<<< mu <- mean(d$x3)                     # [block 1]
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 3]
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< cnt <- sum(d$x1 > 0)                 # [block 4]
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE
