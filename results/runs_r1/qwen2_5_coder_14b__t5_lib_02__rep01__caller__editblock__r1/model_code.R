<<<<<<<
res_29 <- analyze_block_29(d)
=======
res_29 <- analyze_block_29(d)  # count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).
>>>>>>> REPLACE

<<<<<<<
res_41 <- analyze_block_41(d)
=======
res_41 <- analyze_block_41(d)  # x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.
>>>>>>> REPLACE

<<<<<<<
res_44 <- analyze_block_44(d)
=======
res_44 <- analyze_block_44(d)  # count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).
>>>>>>> REPLACE

<<<<<<<
res_47 <- analyze_block_47(d)
=======
res_47 <- analyze_block_47(d)  # This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).
>>>>>>> REPLACE
