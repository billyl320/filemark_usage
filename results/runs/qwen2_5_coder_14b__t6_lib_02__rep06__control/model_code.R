analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean((d$y - predict(m))^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}
