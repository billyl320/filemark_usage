# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze each block
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)

# Blocks 12-55
for (i in 12:55) {
  block_num = i
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$std_x1 = d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ std_x1 + x2, data=d)
  
  # Count observations with x1 > 1 (not > 0).
  cnt = sum(d$x1 > 1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  preds <- predict(m, newdata=data.frame(std_x1=d$std_x1, x2=d$x2))
  resid <- d$y - preds
  rmse = sqrt(mean(resid^2))
  r2 = summary(m)$r.squared
  
  # Save results
  assign(paste0("res_", block_num), list(cnt=cnt, rmse=rmse, r2=r2, n=nrow(d)))
}
