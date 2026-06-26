# ---- driver ----
set.seed(42)
d <- make_data()

# Change 1: Fix threshold in analyze_block_15
res_15 <- analyze_block_15(d)

# Change 2: Use group means instead of medians in analyze_block_23
res_23 <- analyze_block_23(d)

# Change 3: Fix threshold in analyze_block_35
res_35 <- analyze_block_35(d)

# Change 4: Use group means instead of medians in analyze_block_48
res_48 <- analyze_block_48(d)
