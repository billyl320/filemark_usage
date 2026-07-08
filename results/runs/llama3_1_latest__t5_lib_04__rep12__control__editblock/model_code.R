# ---- driver ----
set.seed(42)
d <- make_data()

# Block 1: Summarize data frame
res_1 <- analyze_block_1(d)

# Block 2: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_2 <- analyze_block_2(d)

# Block 3: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_3 <- analyze_block_3(d)

# Block 4: Count observations with x1 > 1 (not > 0).
res_4 <- analyze_block_4(d)

# Block 5: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_5 <- analyze_block_5(d)

# ... rest of the blocks ...

# Block 52: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_52 <- analyze_block_52(d)
d$x1_std <- d$x1 / sd(d$x1)

# Block 53: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_53 <- analyze_block_53(d)

# Block 54: Count observations with x1 > 1 (not > 0).
res_54 <- analyze_block_54(d)
cnt_x1_gt_1 <- sum(d$x1_std > 1)
