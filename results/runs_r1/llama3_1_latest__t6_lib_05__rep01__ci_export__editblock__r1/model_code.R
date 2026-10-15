>>>>>>> SEARCH
m <- lm(y ~ x2, data = d)            # [block 2]
<<<<<<< REPLACE
m <- lm(y ~ x1 + x2, data = d)       # [block 2]

>>>>>>> SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
<<<<<<< REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

>>>>>>> SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
<<<<<<< REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

>>>>>>> SEARCH
mu <- mean(d$x3)                     # [block 73]
<<<<<<< REPLACE
mu <- mean(d$x3, na.rm = TRUE)

>>>>>>> SEARCH
cnt <- sum(d$x1 > 0)                 # [block 76]
<<<<<<< REPLACE
cnt <- sum(d$x1 > 1)
