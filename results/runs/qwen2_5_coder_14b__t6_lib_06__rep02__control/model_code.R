# ---- analyze_block_60 ----
analyze_block_60 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3)
}

# ---- analyze_block_92 ----
analyze_block_92 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_60 <- analyze_block_60(d)
res_92 <- analyze_block_92(d)

print(res_60)
print(res_92)
