# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 57
res_57 <- analyze_block_57(d)

# Analyze block 58
res_58 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# Analyze block 59
res_59 <- {
  counts <- table(d$x1 > 1)
  list(counts = counts)
}

# Analyze block 60
res_60 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 61
res_61 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 62
res_62 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# Analyze block 63
res_63 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
}

# Analyze block 64
res_64 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 65
res_65 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 66
res_66 <- {
  counts <- table(d$x1 > 1)
  list(counts = counts)
}

# Analyze block 67
res_67 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# Analyze block 68
res_68 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
}

# Analyze block 69
res_69 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 70
res_70 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 71
res_71 <- {
  counts <- table(d$x1 > 1)
  list(counts = counts)
}

# Analyze block 72
res_72 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# Analyze block 73
res_73 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
}

# Analyze block 74
res_74 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 75
res_75 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 76
res_76 <- {
  counts <- table(d$x1 > 1)
  list(counts = counts)
}

# Analyze block 77
res_77 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# Analyze block 78
res_78 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
}

# Analyze block 79
res_79 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 80
res_80 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 81
res_81 <- {
  counts <- table(d$x1 > 1)
  list(counts = counts)
}

# Analyze block 82
res_82 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# Analyze block 83
res_83 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
}

# Analyze block 84
res_84 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 85
res_85 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 86
res_86 <- {
  counts <- table(d$x1 > 1)
  list(counts = counts)
}

# Analyze block 87
res_87 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# Analyze block 88
res_88 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
}

# Analyze block 89
res_89 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 90
res_90 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 91
res_91 <- {
  counts <- table(d$x1 > 1)
  list(counts = counts)
}

# Analyze block 92
res_92 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# Analyze block 93
res_93 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
}

# Analyze block 94
res_94 <- {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 95
res_95 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}

# Analyze block 96
res_96 <- {
  counts <- table(d$x1 > 1)
  list(counts = counts)
}
