# ---- driver ----
set.seed(42)
d <- make_data()

res_12 <- analyze_block_12(d)

res_13 <- {
  z <- d$x1 / sd(d$x1)
  m <- lm(y ~ z + x2, data = d)
  preds <- predict(m, newdata = data.frame(z = z, x2 = d$x2))
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

res_17 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_18 <- {
  z <- d$x1 / sd(d$x1)
  m <- lm(y ~ z + x2, data = d)
  preds <- predict(m, newdata = data.frame(z = z, x2 = d$x2))
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

res_27 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
