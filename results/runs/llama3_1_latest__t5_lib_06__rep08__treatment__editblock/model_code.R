# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 1
m <- lm(y ~ x1 + x2, data = d)            # [block 1]
res_1 <- list(m = m)

# ... (rest of the blocks remain unchanged)

# Analyze block 20
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
res_20 <- list(cnt = cnt, prop = prop)

# Analyze block 28
gm <- tapply(d$y, d$g, mean)         # [block 28]
counts <- table(d$g)
res_28 <- list(gm = gm, counts = counts)

# Analyze block 37
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
res_37 <- list(mu = mu, sdv = sdv, rng = rng)
