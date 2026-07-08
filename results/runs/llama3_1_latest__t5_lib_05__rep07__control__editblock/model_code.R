# ---- driver ----
set.seed(42)
d <- make_data()

res_12 <- analyze_block_12(d)

res_13 <- analyze_block_13(d)

res_15 <- analyze_block_15(d)
# Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_17 <- analyze_block_17(d)

res_18 <- analyze_block_18(d)

res_20 <- analyze_block_20(d)
