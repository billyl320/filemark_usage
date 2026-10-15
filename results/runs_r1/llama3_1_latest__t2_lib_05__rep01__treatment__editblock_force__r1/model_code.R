>>>>>>> SEARCH
cnt <- sum(d$x1 > 1)                 # [block 1]
<<<<<<< REPLACE
=======
cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

|||||||
|||||||
|||||||
|||||||

|||||||
m <- lm(y ~ x1 + x2, data = d)            # [block 2]
|||||||
