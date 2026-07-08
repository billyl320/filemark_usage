res_5 <- analyze_block_5(d)
# Before: gm <- tapply(d$y, d$g, median)       # [block 5]
# After: 
gm <- tapply(d$y, d$g, mean)       # [block 5]
