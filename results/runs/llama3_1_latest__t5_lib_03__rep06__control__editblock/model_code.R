# ---- driver ----
set.seed(42)
d <- make_data()

res_15 <- analyze_block_15(d) # changed mean(d$x3, na.rm = TRUE) to mean(d$x3, na.rm = TRUE)

res_40 <- analyze_block_40(d) # changed mean(d$x3, na.rm = TRUE) to mean(d$x3, na.rm = TRUE)

res_13 <- analyze_block_13(d) # changed sum(d$x1 > 0) to sum(d$x1 > 1)

res_38 <- analyze_block_38(d) # changed sum(d$x1 > 0) to sum(d$x1 > 1)
