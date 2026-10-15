<<<<<<< SEARCH
res_1 <- analyze_block_1(d)
=======
m <- lm(y ~ x1 + x2, data = d)            # [block 1]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
res_1 <- list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
res_5 <- analyze_block_5(d)
=======
cnt <- sum(d$x1 > 1)                 # [block 5]
prop <- cnt / nrow(d)
res_5 <- list(cnt = cnt, prop = prop)
>>>>>>> REPLACE

<<<<<<< SEARCH
res_6 <- analyze_block_6(d)
=======
m <- lm(y ~ x1 + x2, data = d)            # [block 6]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
res_6 <- list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
res_7 <- analyze_block_7(d)
=======
mu <- mean(d$x3, na.rm = TRUE)                     # [block 7]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_7 <- list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE
