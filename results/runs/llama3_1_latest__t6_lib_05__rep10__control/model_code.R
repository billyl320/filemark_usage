# ---- block 57 ----
res_57 <- analyze_block_57(d)

# ---- block 58 ----
res_58 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1)
)

# ---- block 59 ----
res_59 <- list(
  counts_x1_gt_1 = sum(d$x1 > 1),
  mean_x2 = mean(d$x2)
)

# ---- block 60 ----
res_60 <- list(
  sdz_x1 = 1,
  mnz_x1 = mean(d$x1) / res_58$sd_x1
)

# ---- block 61 ----
res_61 <- list(
  counts_x1_gt_1 = sum(d$x1 > 1),
  mean_x2 = mean(d$x2)
)

# ---- block 62 ----
res_62 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# ---- block 63 ----
res_63 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1)
)

# ---- block 64 ----
res_64 <- list(
  gm_x2 = tapply(d$x2, d$g, mean),
  counts_g = table(d$g)
)

# ---- block 65 ----
res_65 <- list(
  sdz_x1 = 1,
  mnz_x1 = mean(d$x1) / res_63$sd_x1
)

# ---- block 66 ----
res_66 <- list(
  counts_x1_gt_1 = sum(d$x1 > 1),
  mean_x2 = mean(d$x2)
)

# ---- block 67 ----
res_67 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# ---- block 68 ----
res_68 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1)
)

# ---- block 69 ----
res_69 <- list(
  gm_x2 = tapply(d$x2, d$g, mean),
  counts_g = table(d$g)
)

# ---- block 70 ----
res_70 <- list(
  sdz_x1 = 1,
  mnz_x1 = mean(d$x1) / res_68$sd_x1
)

# ---- block 71 ----
res_71 <- list(
  counts_x1_gt_1 = sum(d$x1 > 1),
  mean_x2 = mean(d$x2)
)

# ---- block 72 ----
res_72 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# ---- block 73 ----
res_73 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1)
)

# ---- block 74 ----
res_74 <- list(
  gm_x2 = tapply(d$x2, d$g, mean),
  counts_g = table(d$g)
)

# ---- block 75 ----
res_75 <- list(
  sdz_x1 = 1,
  mnz_x1 = mean(d$x1) / res_73$sd_x1
)

# ---- block 76 ----
res_76 <- list(
  counts_x1_gt_1 = sum(d$x1 > 1),
  mean_x2 = mean(d$x2)
)

# ---- block 77 ----
res_77 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# ---- block 78 ----
res_78 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1)
)

# ---- block 79 ----
res_79 <- list(
  gm_x2 = tapply(d$x2, d$g, mean),
  counts_g = table(d$g)
)

# ---- block 80 ----
res_80 <- list(
  sdz_x1 = 1,
  mnz_x1 = mean(d$x1) / res_78$sd_x1
)

# ---- block 81 ----
res_81 <- list(
  counts_x1_gt_1 = sum(d$x1 > 1),
  mean_x2 = mean(d$x2)
)

# ---- block 82 ----
res_82 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# ---- block 83 ----
res_83 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1)
)

# ---- block 84 ----
res_84 <- list(
  gm_x2 = tapply(d$x2, d$g, mean),
  counts_g = table(d$g)
)

# ---- block 85 ----
res_85 <- list(
  sdz_x1 = 1,
  mnz_x1 = mean(d$x1) / res_83$sd_x1
)

# ---- block 86 ----
res_86 <- list(
  counts_x1_gt_1 = sum(d$x1 > 1),
  mean_x2 = mean(d$x2)
)

# ---- block 87 ----
res_87 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# ---- block 88 ----
res_88 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1)
)

# ---- block 89 ----
res_89 <- list(
  gm_x2 = tapply(d$x2, d$g, mean),
  counts_g = table(d$g)
)

# ---- block 90 ----
res_90 <- list(
  sdz_x1 = 1,
  mnz_x1 = mean(d$x1) / res_88$sd_x1
)

# ---- block 91 ----
res_91 <- list(
  counts_x1_gt_1 = sum(d$x1 > 1),
  mean_x2 = mean(d$x2)
)

# ---- block 92 ----
res_92 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# ---- block 93 ----
res_93 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1)
)

# ---- block 94 ----
res_94 <- list(
  gm_x2 = tapply(d$x2, d$g, mean),
  counts_g = table(d$g)
)

# ---- block 95 ----
res_95 <- list(
  sdz_x1 = 1,
  mnz_x1 = mean(d$x1) / res_93$sd_x1
)
