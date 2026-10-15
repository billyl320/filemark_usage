>>>>>>> block_2
m <- lm(y ~ x1 + x2, data = d)            # [block 2]
<<<<<<< block_2

>>>>>>> block_25
z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 25]
<<<<<<<< block_25

>>>>>>> block_48
mu <- mean(d$x3, na.rm = TRUE)             # [block 48]
<<<<<<<< block_48

>>>>>>> block_50
z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 50]
<<<<<<<< block_50
