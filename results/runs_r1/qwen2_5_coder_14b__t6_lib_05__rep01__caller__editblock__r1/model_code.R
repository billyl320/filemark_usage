<<<<<<< res_2 <- analyze_block_2(d)
res_2 <- analyze_block_2(d)
=======
res_2 <- analyze_block_7(d)
>>>>>>> REPLACE

<<<<<<< res_25 <- analyze_block_25(d)
res_25 <- analyze_block_25(d)
=======
res_25 <- analyze_block_20(d)
>>>>>>> REPLACE

<<<<<<< res_50 <- analyze_block_50(d)
res_50 <- analyze_block_50(d)
=======
res_50 <- analyze_block_45(d)
>>>>>>> REPLACE

<<<<<<< res_73 <- analyze_block_73(d)
res_73 <- analyze_block_73(d)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< res_76 <- analyze_block_76(d)
res_76 <- analyze_block_76(d)
=======
cnt <- sum(d$x1 > 1)                 # [block 76]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
