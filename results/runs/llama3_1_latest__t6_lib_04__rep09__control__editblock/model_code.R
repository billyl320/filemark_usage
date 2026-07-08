# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)

res_58 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  # count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z2 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, m = m, cnt = cnt, z = z, z2 = z2)
}

res_59 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  # count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  list(gm = gm, m = m, cnt = cnt)
}

res_60 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, z = z)
}

res_61 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, z = z)
}

res_62 <- {
  # count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(cnt = cnt, z = z)
}

res_63 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(gm = gm, m = m)
}

res_64 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, z = z)
}

res_65 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  list(gm = gm)
}

res_66 <- {
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(z = z, m = m)
}

res_67 <- {
  # count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(cnt = cnt, z = z)
}

res_68 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(gm = gm, m = m)
}

res_69 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, z = z)
}

res_70 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  list(gm = gm)
}

res_71 <- {
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(z = z)
}

res_72 <- {
  # count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(cnt = cnt, z = z)
}

res_73 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(gm = gm, m = m)
}

res_74 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, z = z)
}

res_75 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  list(gm = gm)
}

res_76 <- {
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(z = z, m = m)
}

res_77 <- {
  # count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(cnt = cnt, z = z)
}

res_78 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(gm = gm, m = m)
}

res_79 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, z = z)
}

res_80 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  list(gm = gm)
}

res_81 <- {
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(z = z, m = m)
}

res_82 <- {
  # count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(cnt = cnt, z = z)
}

res_83 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(gm = gm, m = m)
}

res_84 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, z = z)
}

res_85 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  list(gm = gm)
}

res_86 <- {
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(z = z, m = m)
}

res_87 <- {
  # count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(cnt = cnt, z = z)
}

res_88 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  
  list(gm = gm, m = m)
}

res_89 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  # standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  list(gm = gm, z = z)
}

res_90 <- {
  # compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  
  list(gm = gm)
}
