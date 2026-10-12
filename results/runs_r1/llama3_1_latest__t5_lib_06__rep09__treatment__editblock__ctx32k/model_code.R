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
=======
m <- lm(y ~ x1 + x2, data = d)       # [block 6]
>>>>>>> analyze_block_1

<<<<<<< analyze_block_5
cnt <- sum(d$x1 > 0)                 # [block 20]
>>>>>>> analyze_block_5
cnt <- sum(d$x1 > 1)

<<<<<<< analyze_block_28
gm <- tapply(d$y, d$g, median)       # [block 28]
>>>>>>> analyze_block_28
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_37
mu <- mean(d$x3)
>>>>>>> analyze_block_37
mu <- mean(d$x3, na.rm = TRUE)
