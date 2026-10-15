<<<<<<< MAKE_DATA
x1 <- rnorm(n)
x2 <- runif(n, -1, 1)
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
x4 <- as.numeric(rpois(n, 3))
g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
data.frame(y, x1, x2, x3, x4, g)
=======
x1 <- rnorm(n)
x2 <- runif(n, -1, 1)
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
x4 <- as.numeric(rpois(n, 3))
g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
data.frame(y, x1, x2, x3, x4, g)
>>>>>>> MAKE_DATA

<<<<<<< ANALYZE_BLOCK_1
cnt <- sum(d$x1 > 0)                 # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                # [block 1]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> ANALYZE_BLOCK_1

<<<<<<< ANALYZE_BLOCK_2
m <- lm(y ~ x1, data = d)            # [block 2]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)        # [block 2]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> ANALYZE_BLOCK_2

<<<<<<< ANALYZE_BLOCK_5
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 5]
sdz <- sd(z)
mnz <- mean(z)
list(sdz = sdz, mnz = mnz)
>>>>>>> ANALYZE_BLOCK_5
