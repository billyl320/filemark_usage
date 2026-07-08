# Analyze block 57
analyze_block_57 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 58
analyze_block_58 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 59
analyze_block_59 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 60
analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(
    rmse = sqrt(mean((d$y - predict(m))^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

# Analyze block 61
analyze_block_61 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdv = sd(d$x3, na.rm = TRUE),
    rng = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

# Analyze block 62
analyze_block_62 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_g = table(d$g)
  )
  return(res)
}

# Analyze block 63
analyze_block_63 <- function(d) {
  res <- list(
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 64
analyze_block_64 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 65
analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(
    rmse = sqrt(mean((d$y - predict(m))^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

# Analyze block 66
analyze_block_66 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdv = sd(d$x3, na.rm = TRUE),
    rng = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

# Analyze block 67
analyze_block_67 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_g = table(d$g)
  )
  return(res)
}

# Analyze block 68
analyze_block_68 <- function(d) {
  res <- list(
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 69
analyze_block_69 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 70
analyze_block_70 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(
    rmse = sqrt(mean((d$y - predict(m))^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

# Analyze block 71
analyze_block_71 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdv = sd(d$x3, na.rm = TRUE),
    rng = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

# Analyze block 72
analyze_block_72 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_g = table(d$g)
  )
  return(res)
}

# Analyze block 73
analyze_block_73 <- function(d) {
  res <- list(
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 74
analyze_block_74 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 75
analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(
    rmse = sqrt(mean((d$y - predict(m))^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

# Analyze block 76
analyze_block_76 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdv = sd(d$x3, na.rm = TRUE),
    rng = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

# Analyze block 77
analyze_block_77 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_g = table(d$g)
  )
  return(res)
}

# Analyze block 78
analyze_block_78 <- function(d) {
  res <- list(
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 79
analyze_block_79 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 80
analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(
    rmse = sqrt(mean((d$y - predict(m))^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

# Analyze block 81
analyze_block_81 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdv = sd(d$x3, na.rm = TRUE),
    rng = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

# Analyze block 82
analyze_block_82 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_g = table(d$g)
  )
  return(res)
}

# Analyze block 83
analyze_block_83 <- function(d) {
  res <- list(
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 84
analyze_block_84 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 85
analyze_block_85 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(
    rmse = sqrt(mean((d$y - predict(m))^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

# Analyze block 86
analyze_block_86 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdv = sd(d$x3, na.rm = TRUE),
    rng = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

# Analyze block 87
analyze_block_87 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_g = table(d$g)
  )
  return(res)
}

# Analyze block 88
analyze_block_88 <- function(d) {
  res <- list(
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 89
analyze_block_89 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 90
analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(
    rmse = sqrt(mean((d$y - predict(m))^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

# Analyze block 91
analyze_block_91 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdv = sd(d$x3, na.rm = TRUE),
    rng = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

# Analyze block 92
analyze_block_92 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_g = table(d$g)
  )
  return(res)
}

# Analyze block 93
analyze_block_93 <- function(d) {
  res <- list(
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 94
analyze_block_94 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}

# Analyze block 95
analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- list(
    rmse = sqrt(mean((d$y - predict(m))^2)),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

# Analyze block 96
analyze_block_96 <- function(d) {
  res <- list(
    x3_mean = mean(d$x3, na.rm = TRUE),
    sdv = sd(d$x3, na.rm = TRUE),
    rng = range(d$x3, na.rm = TRUE)
  )
  return(res)
}

# Analyze block 97
analyze_block_97 <- function(d) {
  res <- list(
    group_means = tapply(d$y, d$g, mean),
    counts_g = table(d$g)
  )
  return(res)
}

# Analyze block 98
analyze_block_98 <- function(d) {
  res <- list(
    sdz = sd(d$x1 - mean(d$x1)) / sd(d$x1),
    mnz = mean(d$x1 - mean(d$x1))
  )
  return(res)
}

# Analyze block 99
analyze_block_99 <- function(d) {
  res <- list(
    counts_x1_gt_1 = sum(d$x1 > 1)
  )
  return(res)
}
