<<<<<<< SEARCH
cnt <- sum(d$x1 > 0)                 # [block 9]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> REPLACE
cnt <- sum(d$x1 > 1)                 # [block 9]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

<<<<<<< SEARCH
gm <- tapply(d$y, d$g, median)       # [block 12]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)         # [block 12]
counts <- table(d$g)
list(gm = gm, counts = counts)

<<<<<<< SEARCH
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 13]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 13]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)

<<<<<<< SEARCH
m <- lm(y ~ x1, data = d)            # [block 15]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)       # [block 15]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
