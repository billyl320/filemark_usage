# analyze_block_60(d)
res_60 <- list(cnt = sum(d$x1 > 1), prop = sum(d$x1 > 1) / nrow(d))

# analyze_block_57(d)
res_57 <- list(mu_x3 = mean(d$x3, na.rm = TRUE),
               sdv_x3 = sd(d$x3, na.rm = TRUE),
               rng_x3 = range(d$x3, na.rm = TRUE))

# analyze_block_59(d)
res_59 <- list(sdz_x1 = 1,
              mnz_x1 = mean(d$x1 / sd(d$x1)))

# analyze_block_60(d)
res_60 <- list(cnt = sum(d$x1 > 1), prop = sum(d$x1 > 1) / nrow(d))

# analyze_block_57(d)
res_57 <- list(mu_x3 = mean(d$x3, na.rm = TRUE),
               sdv_x3 = sd(d$x3, na.rm = TRUE),
               rng_x3 = range(d$x3, na.rm = TRUE))
