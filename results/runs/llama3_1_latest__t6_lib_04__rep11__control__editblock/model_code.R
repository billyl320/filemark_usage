# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)

res_2 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

res_3 <- list(
  var_x1 = var(d$x1),
  sd_x1 = sqrt(var(d$x1)),
  z = (d$x1 - mean(d$x1)) / sd(d$x1),
  sdz = sd(z),
  mnz = mean(z)
)

res_4 <- list(
  coef = coef(lm(y ~ x1 + x2, data=d))
)

res_5 <- list(
  n = nrow(d),
  count_x1_gt_1 = sum(d$x1 > 1)
)

res_6 <- list(
  var_x1 = var(d$x1),
  sd_x1 = sqrt(var(d$x1)),
  z = (d$x1 - mean(d$x1)) / sd(d$x1),
  sdz = sd(z),
  mnz = mean(z)
)

# ... rest of the blocks ...

res_95 <- list(
  coef = coef(lm(y ~ x1 + x2, data=d))
)
