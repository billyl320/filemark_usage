# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)  # no change needed
res_2 <- analyze_block_2(d)  # no change needed
res_3 <- analyze_block_3(d)  # no change needed

res_4 <- {
  m <- lm(y ~ x1 + x2, data = d)
  list(m = summary(m), r2 = summary(m)$r.squared)
}

res_5 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_6 <- analyze_block_6(d)  # no change needed

# ... (rest of the blocks remain unchanged)

res_57 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

res_58 <- analyze_block_58(d)  # no change needed
res_59 <- analyze_block_59(d)  # no change needed

res_60 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

res_61 <- {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
