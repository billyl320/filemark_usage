# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks
res_12 <- analyze_block_12(d) # Average of x3, which contains missing values
res_13 <- analyze_block_13(d) # Group-wise summary of y by factor g (mean)
res_14 <- analyze_block_14(d) # Standardize x1 to unit standard deviation
res_15 <- analyze_block_15(d) # Count observations with x1 > 1

res_16 <- analyze_block_16(d) # Two-predictor linear model and its in-sample RMSE
res_17 <- analyze_block_17(d) # Average of x3, which contains missing values
res_18 <- analyze_block_18(d) # Group-wise summary of y by factor g (mean)
res_19 <- analyze_block_19(d) # Standardize x1 to unit standard deviation

# ... (rest of the script remains the same)

analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1) 
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_13 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
