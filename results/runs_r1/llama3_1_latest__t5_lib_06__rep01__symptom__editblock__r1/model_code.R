# --- Comment 1: block 6 ---
<<<<<<< lm(y ~ x1 + x2, data = d)
=======
lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

# --- Comment 2: block 20 ---
<<<<<<< sum(d$x1 > 0)
=======
sum(d$x1 > 1)
>>>>>>> REPLACE

# --- Comment 3: block 28 ---
<<<<<<< tapply(d$y, d$g, median)
=======
tapply(d$y, d$g, mean)
>>>>>>> REPLACE

# --- Comment 4: block 37 ---
<<<<<<< mean(d$x3)
=======
mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
