# analyze_block_65
res_65 <- list(cnt = sum(d$x1 > 1), prop = sum(d$x1 > 1) / nrow(d))

# analyze_block_57
res_57 <- list(mu_x3 = mean(d$x3, na.rm = TRUE), sdv_x3 = sd(d$x3, na.rm = TRUE), rng_x3 = range(d$x3, na.rm = TRUE))

# analyze_block_59
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
res_59 <- list(sdz = sd(z), mnz = mean(z))

# analyze_block_70
res_70 <- list(cnt = sum(d$x1 > 1), prop = sum(d$x1 > 1) / nrow(d))

# analyze_block_72
res_72 <- list(mu_x3 = mean(d$x3, na.rm = TRUE), sdv_x3 = sd(d$x3, na.rm = TRUE), rng_x3 = range(d$x3, na.rm = TRUE))
