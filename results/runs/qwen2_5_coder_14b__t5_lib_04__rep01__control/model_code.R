# Function to standardize x1 by dividing by sd(x1)
standardize_x1 <- function(d) {
  d$x1 <- d$x1 / sd(d$x1, na.rm = TRUE)
  return(d)
}

# Function to count observations with x1 > 1
count_x1_greater_than_1 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# Updated analyze_block_16 to standardize x1 and count observations with x1 > 1
analyze_block_16 <- function(d) {
  d <- standardize_x1(d)
  res <- count_x1_greater_than_1(d)
  return(res)
}

# Updated analyze_block_28 to include x2 in the linear model (y ~ x1 + x2)
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# Updated analyze_block_38 to include x2 in the linear model (y ~ x1 + x2)
analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# Updated analyze_block_48 to include x2 in the linear model (y ~ x1 + x2)
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# Updated analyze_block_58 to include x2 in the linear model (y ~ x1 + x2)
analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}
