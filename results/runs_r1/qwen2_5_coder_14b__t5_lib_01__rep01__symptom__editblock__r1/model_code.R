<<<<<<< 
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 15]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< 
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)         # [block 28]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< 
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 35]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< 
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)         # [block 48]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE
