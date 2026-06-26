Here are the changes to be made:

1. In `analyze_block_20`, change `cnt <- sum(d$x1 > 0)` to `cnt <- sum(d$x1 > 1)`.

2. In `analyze_block_37`, change `mu <- mean(d$x3)` to `mu <- mean(d$x3, na.rm = TRUE)`.

3. In `analyze_block_59`, change `z <- (d$x1 - mean(d$x1)) / var(d$x1)` to `z <- (d$x1 - mean(d$x1)) / sd(d$x1)`.

4. In `analyze_block_65`, change `cnt <- sum(d$x1 > 0)` to `cnt <- sum(d$x1 > 1)`.

5. In `analyze_block_92`, change `mu <- mean(d$x3)` to `mu <- mean(d$x3, na.rm = TRUE)`.
