analyze_block_55 <- function(d) {
  # 1. Include x2 in the linear model (y ~ x1 + x2) for this block
  # 2. Count observations with x1 > 1 (not > 0)
  # 3. Compute group means of y by g (mean, not median)
  # 4. Compute the mean of x3 with na.rm = TRUE so it is not NA
  
  # Linear model with x2 included
  model <- lm(y ~ x1 + x2, data = d)
  
  # Count observations with x1 > 1
  count_x1_gt_1 <- sum(d$x1 > 1)
  
  # Group means of y by g (mean, not median)
  group_means <- tapply(d$y, d$g, mean)
  
  # Mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  
  return(list(
    model = model,
    count_x1_gt_1 = count_x1_gt_1,
    group_means = group_means,
    mean_x3 = mean_x3
  ))
}
