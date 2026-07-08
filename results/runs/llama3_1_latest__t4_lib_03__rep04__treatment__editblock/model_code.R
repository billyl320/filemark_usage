<<<<<<< make_data
x3 <- rnorm(n, 5, 2)
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3 <- rnorm(n, 5, 2); x3[seq(1, n, by = 10)] <- NA; x3
>>>>>>> make_data

<<<<<<< analyze_block_5
mu <- mean(d$x3)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
=======
mu <- mean(d$x3, na.rm = TRUE); sdv <- sd(d$x3, na.rm = TRUE); rng <- range(d$x3, na.rm = TRUE)
>>>>>>> analyze_block_5

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, median)
counts <- table(d$g)
=======
gm <- tapply(d$y, d$g, mean); counts <- table(d$g)
>>>>>>> analyze_block_6

<<<<<<< analyze_block_9
m <- lm(y ~ x1, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
>>>>>>> analyze_block_9
lm(y ~ x1 + x2, data = d); m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1)
sdz <- sd(z)
mnz <- mean(z)
>>>>>>> analyze_block_12
z <- (d$x1 - mean(d$x1)) / sd(d$x1); sdz <- sd(z); mnz <- mean(z)

<<<<<<< analyze_block_18
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
>>>>>>> analyze_block_18
cnt <- sum(d$x1 > 1); prop <- cnt / nrow(d)
