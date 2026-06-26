# ---- driver ----
set.seed(42)
d <- make_data()

res_35 <- analyze_block_35(d)  # Changed: cnt <- sum(d$x1 > 0) to cnt <- sum(d$x1 > 1)

res_48 <- analyze_block_48(d)  # Changed: gm <- tapply(d$y, d$g, median) to gm <- tapply(d$y, d$g, mean)

res_71 <- analyze_block_71(d)  # Changed: m <- lm(y ~ x1, data = d) to m <- lm(y ~ x1 + x2, data = d)

res_79 <- analyze_block_79(d)  # Changed: z <- (d$x1 - mean(d$x1)) / var(d$x1) to z <- (d$x1 - mean(d$x1)) / sd(d$x1)

res_87 <- analyze_block_87(d)  # Changed: mu <- mean(d$x3) to mu <- mean(d$x3, na.rm = TRUE)
