>>>>>>> SEARCH
cnt <- sum(d$x1 > 1)
<<<<<<< REPLACE
cnt <- sum(d$x1 > 1)

>>>>>>> SEARCH
gm <- tapply(d$y, d$g, mean)
<<<<<<< REPLACE
gm <- tapply(d$y, d$g, mean)

>>>>>>> SEARCH
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
<<<<<<< REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

>>>>>>> SEARCH
m <- lm(y ~ x1 + x2, data = d)
<<<<<<< REPLACE
m <- lm(y ~ x1 + x2, data = d)
