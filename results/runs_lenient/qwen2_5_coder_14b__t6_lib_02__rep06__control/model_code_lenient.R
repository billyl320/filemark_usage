analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rmse <- sqrt(mean((d$y - predict(m))^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}
analyze_block_64 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}
analyze_block_62 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}
analyze_block_61 <- function(d) {
  mx3 <- mean(d$x3, na.rm = TRUE)
  return(mx3)
}
