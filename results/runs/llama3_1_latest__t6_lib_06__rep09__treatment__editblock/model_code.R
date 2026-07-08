# ---- driver ----
set.seed(42)
d <- make_data()

res_20 <- analyze_block_20(d)
cnt <- sum(d$x1 > 1) # Corrected here

res_37 <- analyze_block_37(d)
mu <- mean(d$x3, na.rm = TRUE) # Corrected here

res_59 <- analyze_block_59(d)
z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected here

res_65 <- analyze_block_65(d)
cnt <- sum(d$x1 > 1) # Corrected here

res_92 <- analyze_block_92(d)
mu <- mean(d$x3, na.rm = TRUE) # Corrected here
