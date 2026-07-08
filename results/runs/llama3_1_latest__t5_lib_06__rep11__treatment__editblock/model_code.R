Here are the requested changes:


# ---- driver ----
set.seed(42)
d <- make_data()

## Changes to functions in analyze_block_1.R

*   Change line 24 from `m <- lm(y ~ x1, data = d)` to `m <- lm(y ~ x1 + x2, data = d)`

## Changes to functions in analyze_block_20.R

*   Change line 177 from `cnt <- sum(d$x1 > 0)` to `cnt <- sum(d$x1 > 1)`

## Changes to functions in analyze_block_28.R

*   Change line 243 from `gm <- tapply(d$y, d$g, median)` to `gm <- tapply(d$y, d$g, mean)`

## Changes to functions in analyze_block_37.R

*   Change line 314 from `mu <- mean(d$x3)` to `mu <- mean(d$x3, na.rm = TRUE)`

## Changes to functions in analyze_block_15.R

*   Change line 178 from `cnt <- sum(d$x1 > 0)` to `cnt <- sum(d$x1 > 1)`

The other blocks (2-13 and 14-55) do not have any requested changes.
