# ---- driver ----
set.seed(42)
d <- make_data()

# Change 1: Count observations with x1 > 1 (not > 0).
res_1 <- analyze_block_1(d)

# Change 2: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_2 <- analyze_block_2(d)

# Change 3: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_3 <- analyze_block_3(d)

# Change 4: Count observations with x1 > 1 (not > 0).
res_4 <- analyze_block_4(d)

# Change 5: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_5 <- analyze_block_5(d)
