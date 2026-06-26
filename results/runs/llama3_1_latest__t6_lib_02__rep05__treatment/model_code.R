# ---- driver ----
set.seed(42)
d <- make_data()

# Change in block 20: use both predictors x1 and x2
res_20 <- analyze_block_20(d)

# Changes in blocks 29, 39: count x1 > 1 (not x1 > 0)
res_29 <- analyze_block_29(d)
res_39 <- analyze_block_39(d)

# Change in block 47: report group MEANS (not medians)
res_47 <- analyze_block_47(d)

# Change in block 61: use mean(d$x3, na.rm = TRUE) to handle NA values
res_61 <- analyze_block_61(d)
