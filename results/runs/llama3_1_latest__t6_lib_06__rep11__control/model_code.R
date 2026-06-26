# ---- driver ----
set.seed(42)
d <- make_data()

# Apply changes to each block
for (block in 1:95) {
  if (block == 60 | block == 65 | block == 70 | block == 75 | block == 80 | block == 85 | block == 90 | block == 95) {
    res <- analyze_block_(block)(d)
    cnt <- sum(res$cnt)
    mean_x3 <- mean(d$x1, na.rm = TRUE)
    sd_x1 <- sd(d$x1)
    z <- (d$x1 - mean_x3) / sd_x1
    sdz <- sd(z)
    mnz <- mean(z)
    res <- list(cnt = cnt, prop = cnt/length(d$x1), mean_x3 = mean_x3, sd_x1 = sd_x1, z = z, sdz = sdz, mnz = mnz)
  } else {
    res <- analyze_block_(block)(d)
  }
  
  assign(paste0("res_", block), res)
}
