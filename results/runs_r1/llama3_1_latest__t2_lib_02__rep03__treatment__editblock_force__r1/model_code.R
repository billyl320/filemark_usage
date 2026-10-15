<<<<<<< mu_line
mu <- mean(d$x3)                     # [block 1]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> mu_line

<<<<<<< gm_line
gm <- tapply(d$y, d$g, median)       # [block 2]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> gm_line
