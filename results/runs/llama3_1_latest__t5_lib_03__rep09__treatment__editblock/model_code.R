# ---- driver ----
set.seed(42)
d <- make_data()

# Block 5
res_5 <- analyze_block_5(d)

# Block 25
res_25 <- analyze_block_25(d)

# Block 38
res_38 <- analyze_block_38(d)

# Block 53
res_53 <- analyze_block_53(d)
