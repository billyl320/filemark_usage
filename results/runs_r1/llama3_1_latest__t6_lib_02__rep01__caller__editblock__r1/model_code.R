analyze_block_20 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_29 <- analyze_block_29(d) <- list(cnt = sum(d$x1 > 1), prop = sum(d$x1 > 1) / nrow(d))

res_39 <- analyze_block_39(d) <- list(cnt = sum(d$x1 > 1), prop = sum(d$x1 > 1) / nrow(d))

res_47 <- analyze_block_47(d) <- list(gm = tapply(d$y, d$g, mean), counts = table(d$g))

res_61 <- analyze_block_61(d) <- list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE), rng = range(d$x3, na.rm = TRUE))
