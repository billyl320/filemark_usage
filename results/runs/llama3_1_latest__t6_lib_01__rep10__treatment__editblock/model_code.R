Here are the requested changes:

1. In `analyze_block_35()`, change `cnt <- sum(d$x1 > 0)` to `cnt <- sum(d$x1 > 1)`.

2. In `analyze_block_48()`, change `gm <- tapply(d$y, d$g, median)` to `gm <- tapply(d$y, d$g, mean)`.

3. In `analyze_block_71()`, change `m <- lm(y ~ x1, data = d)` to `m <- lm(y ~ x1 + x2, data = d)`.

4. In `analyze_block_79()`, change `z <- (d$x1 - mean(d$x1)) / var(d$x1)` to `z <- (d$x1 - mean(d$x1)) / sd(d$x1)`.

5. In `analyze_block_87()`, change `mu <- mean(d$x3)` to `mu <- mean(d$x3, na.rm = TRUE)`.
