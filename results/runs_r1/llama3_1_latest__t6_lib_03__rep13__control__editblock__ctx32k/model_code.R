```r
<<<<<<< analyze_block_1
gm <- tapply(d$y, d$g, mean)         # [block 1]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
gm <- tapply(d$y, d$g, mean)         # [block 1]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> REPLACE

<<<<<<< analyze_block_2
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_3
cnt <- sum(d$x1 > 1)                 # [block 3]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_4
m <- lm(y ~ x1 + x2, data = d)       # [block 4]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 4]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, mean)         # [block 6]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_7
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 7]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 7]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_8
cnt <- sum(d$x1 > 1)                 # [block 8]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_9
m <- lm(y ~ x1 + x2, data = d)       # [block 9]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 9]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_10
mu <- mean(d$x3)                     # [block 10]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 10]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_11
gm <- tapply(d$y, d$g, mean)         # [block 11]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 12]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_13
cnt <- sum(d$x1 > 1)                 # [block 13]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_14
m <- lm(y ~ x1 + x2, data = d)       # [block 14]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 14]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_15
mu <- mean(d$x3)                     # [block 15]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 15]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_16
gm <- tapply(d$y, d$g, mean)         # [block 16]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_17
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 17]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 17]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_18
cnt <- sum(d$x1 > 1)                 # [block 18]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_19
m <- lm(y ~ x1 + x2, data = d)       # [block 19]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 19]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_20
mu <- mean(d$x3)                     # [block 20]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 20]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_21
gm <- tapply(d$y, d$g, mean)         # [block 21]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_22
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 22]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 22]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_23
cnt <- sum(d$x1 > 1)                 # [block 23]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_24
m <- lm(y ~ x1 + x2, data = d)       # [block 24]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 24]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_25
mu <- mean(d$x3)                     # [block 25]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_26
gm <- tapply(d$y, d$g, mean)         # [block 26]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_27
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 27]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 27]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_28
cnt <- sum(d$x1 > 1)                 # [block 28]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_29
m <- lm(y ~ x1 + x2, data = d)       # [block 29]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 29]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_30
mu <- mean(d$x3)                     # [block 30]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 30]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_31
gm <- tapply(d$y, d$g, mean)         # [block 31]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_32
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 32]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 32]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_33
cnt <- sum(d$x1 > 1)                 # [block 33]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_34
m <- lm(y ~ x1 + x2, data = d)       # [block 34]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 34]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_35
mu <- mean(d$x3)                     # [block 35]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 35]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_36
gm <- tapply(d$y, d$g, mean)         # [block 36]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_37
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 37]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 37]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_38
cnt <- sum(d$x1 > 1)                 # [block 38]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_39
m <- lm(y ~ x1 + x2, data = d)       # [block 39]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 39]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_40
mu <- mean(d$x3)                     # [block 40]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 40]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_41
gm <- tapply(d$y, d$g, mean)         # [block 41]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_42
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 42]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 42]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_43
cnt <- sum(d$x1 > 1)                 # [block 43]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_44
m <- lm(y ~ x1, data = d)            # [block 44]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 44]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_45
mu <- mean(d$x3)                     # [block 45]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 45]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_46
gm <- tapply(d$y, d$g, mean)         # [block 46]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_47
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 47]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 47]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_48
cnt <- sum(d$x1 > 1)                 # [block 48]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_49
m <- lm(y ~ x1 + x2, data = d)       # [block 49]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 49]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_50
mu <- mean(d$x3)                     # [block 50]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 50]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_51
gm <- tapply(d$y, d$g, mean)         # [block 51]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_52
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 52]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 52]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_53
cnt <- sum(d$x1 > 1)                 # [block 53]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_54
m <- lm(y ~ x1 + x2, data = d)       # [block 54]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 54]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_55
mu <- mean(d$x3)                     # [block 55]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 55]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_56
gm <- tapply(d$y, d$g, mean)         # [block 56]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_57
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 57]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 57]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_58
cnt <- sum(d$x1 > 1)                 # [block 58]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_59
m <- lm(y ~ x1 + x2, data = d)       # [block 59]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 59]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_60
mu <- mean(d$x3)                     # [block 60]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 60]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_61
gm <- tapply(d$y, d$g, mean)         # [block 61]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_62
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 62]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 62]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_63
cnt <- sum(d$x1 > 1)                 # [block 63]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_64
m <- lm(y ~ x1 + x2, data = d)       # [block 64]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 64]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_65
mu <- mean(d$x3)                     # [block 65]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 65]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_66
gm <- tapply(d$y, d$g, mean)         # [block 66]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_67
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 67]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 67]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_68
cnt <- sum(d$x1 > 1)                 # [block 68]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_69
m <- lm(y ~ x1 + x2, data = d)       # [block 69]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 69]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_70
mu <- mean(d$x3)                     # [block 70]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 70]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_71
gm <- tapply(d$y, d$g, mean)         # [block 71]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_72
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 72]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 72]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_73
cnt <- sum(d$x1 > 1)                 # [block 73]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_74
m <- lm(y ~ x1 + x2, data = d)       # [block 74]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 74]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_75
mu <- mean(d$x3)                     # [block 75]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 75]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_76
gm <- tapply(d$y, d$g, mean)         # [block 76]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_77
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 77]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 77]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_78
cnt <- sum(d$x1 > 1)                 # [block 78]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_79
m <- lm(y ~ x1 + x2, data = d)       # [block 79]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 79]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< analyze_block_80
mu <- mean(d$x3)                     # [block 80]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 80]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< analyze_block_81
gm <- tapply(d$y, d$g, mean)         # [block 81]
counts <- table(d$g)
list(gm = gm, counts = counts)
=======
# no change needed
>>>>>>> REPLACE

<<<<<<< analyze_block_82
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 82]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 82]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< analyze_block_83
cnt <- sum(d$x1 > 
