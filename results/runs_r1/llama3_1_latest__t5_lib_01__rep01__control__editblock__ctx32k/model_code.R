# block 15
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)                 # [block 15]
<<<<<<< SEARCH
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
|||||||
>>>>
cnt <- sum(d$x1 > 0)                 # [block 15]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# block 23
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)         # [block 23]
<<<<<<< SEARCH
counts <- table(d$g)
list(gm = gm, counts = counts)
|||||||
>>>>
gm <- tapply(d$y, d$g, median)       # [block 23]
counts <- table(d$g)
list(gm = gm, counts = counts)

# block 25
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)                 # [block 25]
<<<<<<< SEARCH
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
|||||||
>>>>
cnt <- sum(d$x1 > 0)                 # [block 25]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# block 33
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)         # [block 33]
<<<<<<< SEARCH
counts <- table(d$g)
list(gm = gm, counts = counts)
|||||||
>>>>
gm <- tapply(d$y, d$g, median)       # [block 33]
counts <- table(d$g)
list(gm = gm, counts = counts)
