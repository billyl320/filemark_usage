# analyze_block_57 <- function(d) {
analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_59 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}

analyze_block_62 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}
