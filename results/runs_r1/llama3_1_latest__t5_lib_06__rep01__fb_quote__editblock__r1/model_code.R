# ---- edit block 1 ----
<<<<<<< m <- lm(y ~ x1, data = d)
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

# ---- edit block 20 ----
<<<<<<< cnt <- sum(d$x1 > 0)
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

# ---- edit block 28 ----
<<<<<<< gm <- tapply(d$y, d$g, median)
gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

# ---- edit block 37 ----
<<<<<<< mu <- mean(d$x3)
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
