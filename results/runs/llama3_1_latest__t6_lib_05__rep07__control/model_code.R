# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 57
res_57 <- analyze_block_57(d)

# Analyze block 58
res_58 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1),
  mnz = mean(d$x1 / d$sd_x1)
)

# Analyze block 59
res_59 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

# Analyze block 60
res_60 <- list(
  sdz = 1,
  mnz = mean(d$x1 / res_58$sd_x1)
)

# Analyze block 61
res_61 <- list(
  cnt = sum(d$x1 > 1),
  prop = res_61$cnt / nrow(d)
)

# Analyze block 62
res_62 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# Analyze block 63
res_63 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1),
  rng = range(d$x3, na.rm = TRUE)
)

# Analyze block 64
res_64 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

# Analyze block 65
res_65 <- list(
  sdz = 1,
  mnz = mean(d$x1 / res_63$sd_x1)
)

# Analyze block 66
res_66 <- list(
  cnt = sum(d$x1 > 1),
  prop = res_66$cnt / nrow(d)
)

# Analyze block 67
res_67 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# Analyze block 68
res_68 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1),
  rng = range(d$x3, na.rm = TRUE)
)

# Analyze block 69
res_69 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

# Analyze block 70
res_70 <- list(
  sdz = 1,
  mnz = mean(d$x1 / res_68$sd_x1)
)

# Analyze block 71
res_71 <- list(
  cnt = sum(d$x1 > 1),
  prop = res_71$cnt / nrow(d)
)

# Analyze block 72
res_72 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# Analyze block 73
res_73 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1),
  rng = range(d$x3, na.rm = TRUE)
)

# Analyze block 74
res_74 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

# Analyze block 75
res_75 <- list(
  sdz = 1,
  mnz = mean(d$x1 / res_73$sd_x1)
)

# Analyze block 76
res_76 <- list(
  cnt = sum(d$x1 > 1),
  prop = res_76$cnt / nrow(d)
)

# Analyze block 77
res_77 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# Analyze block 78
res_78 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1),
  rng = range(d$x3, na.rm = TRUE)
)

# Analyze block 79
res_79 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

# Analyze block 80
res_80 <- list(
  sdz = 1,
  mnz = mean(d$x1 / res_78$sd_x1)
)

# Analyze block 81
res_81 <- list(
  cnt = sum(d$x1 > 1),
  prop = res_81$cnt / nrow(d)
)

# Analyze block 82
res_82 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# Analyze block 83
res_83 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1),
  rng = range(d$x3, na.rm = TRUE)
)

# Analyze block 84
res_84 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

# Analyze block 85
res_85 <- list(
  sdz = 1,
  mnz = mean(d$x1 / res_83$sd_x1)
)

# Analyze block 86
res_86 <- list(
  cnt = sum(d$x1 > 1),
  prop = res_86$cnt / nrow(d)
)

# Analyze block 87
res_87 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# Analyze block 88
res_88 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1),
  rng = range(d$x3, na.rm = TRUE)
)

# Analyze block 89
res_89 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

# Analyze block 90
res_90 <- list(
  sdz = 1,
  mnz = mean(d$x1 / res_88$sd_x1)
)

# Analyze block 91
res_91 <- list(
  cnt = sum(d$x1 > 1),
  prop = res_91$cnt / nrow(d)
)

# Analyze block 92
res_92 <- list(
  rmse = sqrt(mean((d$y - predict(lm(y ~ x1 + x2, data = d)))^2)),
  r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared,
  n = nrow(d)
)

# Analyze block 93
res_93 <- list(
  mean_x3 = mean(d$x3, na.rm = TRUE),
  sd_x1 = sd(d$x1),
  rng = range(d$x3, na.rm = TRUE)
)

# Analyze block 94
res_94 <- list(
  gm = tapply(d$y, d$g, mean),
  counts = table(d$g)
)

# Analyze block 95
res_95 <- list(
  sdz = 1,
  mnz = mean(d$x1 / res_93$sd_x1)
)
