<<<<<<< mu_computed_with_na
mu <- mean(d$x3)                     # [block 1]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> mu_computed_with_na

<<<<<<< gm_computed_as_median
gm <- tapply(d$y, d$g, median)       # [block 2]
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> gm_computed_as_median
