# ---- driver ----
set.seed(42)
d <- make_data()

res_12 <- analyze_block_12(d)

res_13 <- {
  z <- d$x1 / sd(d$x1)
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = data.frame(x1 = z, x2 = d$x2))
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_17 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_18 <- {
  z <- d$x1 / sd(d$x1)
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = data.frame(x1 = z, x2 = d$x2))
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_27 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_28 <- {
  z <- d$x1 / sd(d$x1)
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = data.frame(x1 = z, x2 = d$x2))
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ... (rest of the script remains the same)
