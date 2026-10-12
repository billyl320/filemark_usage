<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 25]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
>>>>>>> REPLACE

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 38]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 38]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
mu <- mean(d$x3)                     # [block 50]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 50]
>>>>>>> REPLACE

<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 53]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 53]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
