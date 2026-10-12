<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
>>>>>>> REPLACE

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 22]
=======
cnt <- sum(d$x1 > 1)                 # [block 22]
>>>>>>> REPLACE
