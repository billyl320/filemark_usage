The script has already been updated to meet all the requested changes:

1. Group means of y by g are computed using `tapply(d$y, d$g, mean)` in `make_data()`.
2. In `analyze_block_61`, x1 is standardized by dividing by `sd(x1)`, ensuring `sdz == 1`.
3. The linear model includes both x1 and x2 (`y ~ x1 + x2`) in `analyze_block_63`.
4. Observations with x1 > 1 are counted in `analyze_block_62`.
5. In `analyze_block_66`, x1 is standardized by dividing by `sd(x1)`, ensuring `sdz == 1`.

The changes have been applied consistently across the script where applicable.
