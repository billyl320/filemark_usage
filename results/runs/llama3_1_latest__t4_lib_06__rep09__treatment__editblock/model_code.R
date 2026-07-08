```r
<<<<<<< make_data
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
>>>>>>> make_data

<<<<<<< analyze_block_1
m <- lm(y ~ x1, data = d)            # [block 1]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 1]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< make_data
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
>>>>>>> make_data

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)                 # [block 5]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
cnt <- sum(d$x1 > 1)                 # [block 5]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
>>>>>>> analyze_block_5

<<<<<<< make_data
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
>>>>>>> make_data

<<<<<<< analyze_block_6
m <- lm(y ~ x1, data = d)            # [block 6]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 6]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_6

<<<<<<< make_data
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
>>>>>>> make_data

<<<<<<< analyze_block_7
mu <- mean(d$x3)                     # [block 7]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_7

<<<<<<< make_data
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
>>>>>>> make_data

<<<<<<< analyze_block_1
m <- lm(y ~ x1, data = d)            # [block 1]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 1]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_1

<<<<<<< make_data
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
>>>>>>> make_data

<<<<<<< analyze_block_6
m <- lm(y ~ x1, data = d)            # [block 6]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 6]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_6

<<<<<<< make_data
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
>>>>>>> make_data

<<<<<<< analyze_block_7
mu <- mean(d$x3)                     # [block 7]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_7
