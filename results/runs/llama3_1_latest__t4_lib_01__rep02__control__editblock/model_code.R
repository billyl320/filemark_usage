```r
<<<<<<< BLOCK_3
gm <- tapply(d$y, d$g, median)
=======
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< BLOCK_7
mu <- mean(d$x3)
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< BLOCK_5
cnt <- sum(d$x1 > 0)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)

<<<<<<< BLOCK_11
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d) # already correct in original script

# No changes needed for BLOCK_16 as the requested change was to include x2 in the linear model,
# but it's actually included.
