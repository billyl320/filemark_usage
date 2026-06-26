# ---- driver ----
set.seed(42)
d <- make_data()

# Block 16: Standardize x1 by dividing by sd(x1), include x2 in linear model, count observations with x1 > 1
res_16 <- analyze_block_16(d)

# Block 17: Count observations with x1 > 1
res_17 <- analyze_block_17(d)

# Block 18: Include x2 in linear model (y ~ x1 + x2)
res_18 <- analyze_block_18(d)

# Block 21: Standardize x1 by dividing by sd(x1) (so sdz == 1), include x2 in linear model
res_21 <- analyze_block_21(d)

# Block 27: Count observations with x1 > 1
res_27 <- analyze_block_27(d)

# Block 28: Include x2 in linear model (y ~ x1 + x2)
res_28 <- analyze_block_28(d)

# Block 31: Standardize x1 by dividing by sd(x1) (so sdz == 1), include x2 in linear model
res_31 <- analyze_block_31(d)

# Block 37: Count observations with x1 > 1
res_37 <- analyze_block_37(d)

# Block 38: Include x2 in linear model (y ~ x1 + x2)
res_38 <- analyze_block_38(d)

# Block 41: Standardize x1 by dividing by sd(x1) (so sdz == 1), include x2 in linear model
res_41 <- analyze_block_41(d)

# Block 47: Count observations with x1 > 1
res_47 <- analyze_block_47(d)

# Block 48: Include x2 in linear model (y ~ x1 + x2)
res_48 <- analyze_block_48(d)

# Block 51: Standardize x1 by dividing by sd(x1) (so sdz == 1), include x2 in linear model
res_51 <- analyze_block_51(d)

# Block 52: Count observations with x1 > 1
res_52 <- analyze_block_52(d)

# Block 53: Include x2 in linear model (y ~ x1 + x2)
res_53 <- analyze_block_53(d)
