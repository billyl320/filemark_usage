<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
=======
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>> REPLACE

<<<<<<< analyze_block_10
mu <- mean(d$x3, na.rm = TRUE)       # [block 10]
>>>>>>> REPLACE

<<<<<<< analyze_block_25
cnt <- sum(d$x1 > 0)                 # [block 25]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< analyze_block_35
cnt <- sum(d$x1 > 1)                 # [block 35]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
