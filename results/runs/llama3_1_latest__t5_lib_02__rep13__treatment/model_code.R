cnt <- sum(d$x1 > 1)                 # [block 29]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
