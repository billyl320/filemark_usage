<<<<<<< BLOCK_1
res_15 <- analyze_block_15(d)
=======
res_15 <- analyze_block_15(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< BLOCK_2
res_23 <- analyze_block_23(d)
=======
res_23 <- analyze_block_23(d)$gm
>>>>>>> REPLACE

<<<<<<< BLOCK_3
res_35 <- analyze_block_35(d)
=======
res_35 <- sum(d$x1 > 1) / nrow(d)
>>>>>>> REPLACE

<<<<<<< BLOCK_4
res_48 <- analyze_block_48(d)
=======
res_48 <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE
