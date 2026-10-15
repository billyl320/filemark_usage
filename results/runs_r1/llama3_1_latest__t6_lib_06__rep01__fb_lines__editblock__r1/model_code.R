>>>>>>> 307
cnt <- sum(d$x1 > 1)
<<<<<<< 
cnt <- sum(d$x1 > 0)
|||||||
cnt <- sum(d$x1 > 1)

>>>>>>> 444
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
<<<<<
mu <- mean(d$x3)
|||||||
mu <- mean(d$x3, na.rm = TRUE)

>>>>>>> 619
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 39]
<<<<<<< 
z <- (d$x1 - mean(d$x1)) / var(d$x1)
|||||||
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

>>>>>>> 667
cnt <- sum(d$x1 > 1)                 # [block 40]
<<<<<
cnt <- sum(d$x1 > 0)
|||||||
cnt <- sum(d$x1 > 1)

>>>>>>> 884
mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
<<<<<<< 
mu <- mean(d$x3)
|||||||
mu <- mean(d$x3, na.rm = TRUE)
