# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)

res_58 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_59 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_60 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_61 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_62 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_63 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_64 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_65 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_66 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_67 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_68 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_69 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}

res_70 <- {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, sdz = sdz, mnz = mnz, rmse = sqrt(mean(resid^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt)
}
