# ---- driver ----
set.seed(42)
d <- make_data()

# Block 1: Fit model y ~ x1 + x2
m <- lm(y ~ x1 + x2, data = d)            # [block 1]
res_1 <- list(coefficients(m), residuals(m), fitted(m))

# ... (rest of the code remains the same)

# Block 20: Count x1 > 1
cnt <- sum(d$x1 > 1)
res_20 <- list(cnt, cnt / nrow(d))

# Block 28: Group means
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
res_28 <- list(gm, counts)

# Block 37: Mean of x3 (with NA removed)
mu <- mean(d$x3, na.rm = TRUE)
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_37 <- list(mu, sdv, rng)
