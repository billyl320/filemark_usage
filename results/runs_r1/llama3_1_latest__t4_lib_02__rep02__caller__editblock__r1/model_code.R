<<<<<<< block 9
res_9 <- analyze_block_9(d)
=======
res_9 <- analyze_block_9(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< block 12
res_12 <- analyze_block_12(d)
=======
res_12 <- analyze_block_12(d, tapply(d$y, d$g, mean))
>>>>>>> REPLACE

<<<<<<< block 13
res_13 <- analyze_block_13(d)
=======
res_13 <- analyze_block_13(d, sd(d$x1))
>>>>>>> REPLACE

<<<<<<< block 15
res_15 <- analyze_block_15(d)
=======
res_15 <- analyze_block_15(d, lm(y ~ x1 + x2, data = d))
>>>>>>> REPLACE
