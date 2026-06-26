# ---- driver ----
set.seed(42)
d <- make_data()

# Change 1: Compute mean of x3 with na.rm = TRUE
res_15 <- analyze_block_15(d)

# Change 2: Compute mean of x3 with na.rm = TRUE (again, because it's a different block)
res_25 <- analyze_block_25(d)

# Change 3: Count observations with x1 > 1 (not > 0) in block 13
res_13_cnt <- sum(d$x1 > 1)
res_43 <- list(cnt = res_13_cnt, prop = res_13_cnt / nrow(d))

# Change 4: Count observations with x1 > 1 (not > 0) in block 23
res_23_cnt <- sum(d$x1 > 1)
res_53 <- list(cnt = res_23_cnt, prop = res_23_cnt / nrow(d))
