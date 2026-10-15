make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  data.frame(y, x1, x2, x3, x4, g)
}

analyze_block_5 <- function(d) {
<<<<<<< mu <- mean(d$x3)                     # [block 5]
mu <- mean(d$x3, na.rm = TRUE) 
=======
>>>>>>> REPLACE
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_6 <- function(d) {
<<<<<<< gm <- tapply(d$y, d$g, median)       # [block 6]
gm <- tapply(d$y, d$g, mean)
=======
>>>>>>> REPLACE
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_9 <- function(d) {
<<<<<<< m <- lm(y ~ x1, data = d)            # [block 9]
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_12 <- function(d) {
<<<<<<< z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
