# ---- modified functions ----

analyze_block_1 <- function(d) {
  # compute summary statistics for x1
  sum_x1 <- mean(d$x1)
  return(list(sum_x1 = sum_x1))
}

analyze_block_2 <- function(d) {
  # compute summary statistics for x2
  sum_x2 <- mean(d$x2)
  return(list(sum_x2 = sum_x2))
}

...

# modified analyze_block_57, 58, 59 and 60

analyze_block_57 <- function(d) {
  # count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1))
}

analyze_block_58 <- function(d) {
  # compute group means of y by g (mean, not median)
  gm_y_by_g_mean <- tapply(d$y, d$g, mean)
  return(list(gm_y_by_g_mean = gm_y_by_g_mean))
}

analyze_block_59 <- function(d) {
  # count observations with x1 > 0
  cnt_x1_gt_0 <- sum(d$x1 > 0)
  return(list(cnt_x1_gt_0 = cnt_x1_gt_0))
}

analyze_block_60 <- function(d) {
  # compute the mean of x3 with na.rm = TRUE so it is not NA
  mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3_na_rm = mu_x3_na_rm))
}

# modified analyze_block_65

analyze_block_65 <- function(d) {
  # two-predictor linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2, n = nrow(d)))
}

# ---- driver code ----

set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
...
res_95 <- analyze_block_95(d)

# print results
for (i in 1:95) {
  cat(paste("Block", i, ": ", names(res_[[i]])[1], "=", res_[[i]][[1]], "\n"))
}
