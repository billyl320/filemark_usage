# ---- analyze_block_16 ----
analyze_block_16 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1_std + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  
  # Return results
  list(
    sdz = sd(d$x1_std),
    mnz = mean(d$x1_std),
    rmse = sqrt(mean(resid^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d),
    cnt = cnt,
    prop = cnt / nrow(d)
  )
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  
  # Return results
  list(
    rmse = sqrt(mean(resid^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d),
    cnt = cnt,
    prop = cnt / nrow(d)
  )
}
