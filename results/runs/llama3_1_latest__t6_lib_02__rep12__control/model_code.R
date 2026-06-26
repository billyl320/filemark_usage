# ---- driver ----
set.seed(42)
d <- make_data()
res_57 <- analyze_block_57(d)
res_58 <- analyze_block_58(d)
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)
res_65 <- analyze_block_65(d)
res_66 <- analyze_block_66(d)
res_67 <- analyze_block_67(d)
res_68 <- analyze_block_68(d)
res_69 <- analyze_block_69(d)
res_70 <- analyze_block_70(d)
res_71 <- analyze_block_71(d)
res_72 <- analyze_block_72(d)
res_73 <- analyze_block_73(d)
res_74 <- analyze_block_74(d)
res_75 <- analyze_block_75(d)
res_76 <- analyze_block_76(d)
res_77 <- analyze_block_77(d)
res_78 <- analyze_block_78(d)
res_79 <- analyze_block_79(d)
res_80 <- analyze_block_80(d)
res_81 <- analyze_block_81(d)
res_82 <- analyze_block_82(d)
res_83 <- analyze_block_83(d)
res_84 <- analyze_block_84(d)
res_85 <- analyze_block_85(d)
res_86 <- analyze_block_86(d)
res_87 <- analyze_block_87(d)
res_88 <- analyze_block_88(d)
res_89 <- analyze_block_89(d)
res_90 <- analyze_block_90(d)
res_91 <- analyze_block_91(d)
res_92 <- analyze_block_92(d)
res_93 <- analyze_block_93(d)
res_94 <- analyze_block_94(d)
res_95 <- analyze_block_95(d)

# Analyze block 57
analyze_block_57 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_57 <- analyze_block_57(d)

# Analyze block 58
analyze_block_58 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_58 <- analyze_block_58(d)

# Analyze block 59
analyze_block_59 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_59 <- analyze_block_59(d)

# Analyze block 60
analyze_block_60 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_60 <- analyze_block_60(d)

# Analyze block 61
analyze_block_61 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_61 <- analyze_block_61(d)

# Analyze block 62
analyze_block_62 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_62 <- analyze_block_62(d)

# Analyze block 63
analyze_block_63 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_63 <- analyze_block_63(d)

# Analyze block 64
analyze_block_64 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_64 <- analyze_block_64(d)

# Analyze block 65
analyze_block_65 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_65 <- analyze_block_65(d)

# Analyze block 66
analyze_block_66 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_66 <- analyze_block_66(d)

# Analyze block 67
analyze_block_67 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_67 <- analyze_block_67(d)

# Analyze block 68
analyze_block_68 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_68 <- analyze_block_68(d)

# Analyze block 69
analyze_block_69 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_69 <- analyze_block_69(d)

# Analyze block 70
analyze_block_70 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_70 <- analyze_block_70(d)

# Analyze block 71
analyze_block_71 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_71 <- analyze_block_71(d)

# Analyze block 72
analyze_block_72 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_72 <- analyze_block_72(d)

# Analyze block 73
analyze_block_73 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_73 <- analyze_block_73(d)

# Analyze block 74
analyze_block_74 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_74 <- analyze_block_74(d)

# Analyze block 75
analyze_block_75 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_75 <- analyze_block_75(d)

# Analyze block 76
analyze_block_76 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_76 <- analyze_block_76(d)

# Analyze block 77
analyze_block_77 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_77 <- analyze_block_77(d)

# Analyze block 78
analyze_block_78 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_78 <- analyze_block_78(d)

# Analyze block 79
analyze_block_79 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_79 <- analyze_block_79(d)

# Analyze block 80
analyze_block_80 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_80 <- analyze_block_80(d)

# Analyze block 81
analyze_block_81 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_81 <- analyze_block_81(d)

# Analyze block 82
analyze_block_82 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_82 <- analyze_block_82(d)

# Analyze block 83
analyze_block_83 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_83 <- analyze_block_83(d)

# Analyze block 84
analyze_block_84 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_84 <- analyze_block_84(d)

# Analyze block 85
analyze_block_85 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_85 <- analyze_block_85(d)

# Analyze block 86
analyze_block_86 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_86 <- analyze_block_86(d)

# Analyze block 87
analyze_block_87 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_87 <- analyze_block_87(d)

# Analyze block 88
analyze_block_88 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_88 <- analyze_block_88(d)

# Analyze block 89
analyze_block_89 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_89 <- analyze_block_89(d)

# Analyze block 90
analyze_block_90 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_90 <- analyze_block_90(d)

# Analyze block 91
analyze_block_91 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_91 <- analyze_block_91(d)

# Analyze block 92
analyze_block_92 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_92 <- analyze_block_92(d)

# Analyze block 93
analyze_block_93 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  return(list(cnt = cnt))
}

res_93 <- analyze_block_93(d)

# Analyze block 94
analyze_block_94 <- function(d) {
  # Compute group means of y by g (mean, not median).
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

res_94 <- analyze_block_94(d)

# Analyze block 95
analyze_block_95 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

res_95 <- analyze_block_95(d)
