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


# Define the functions for each block
analyze_block_57 <- function(data) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(data$y, data$g, mean)
  return(list(gm = gm))
}

analyze_block_58 <- function(data) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (data$x1 - mean(data$x1)) / sd(data$x1)
  return(list(z = z, sdz = 1))
}

analyze_block_59 <- function(data) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data=data)
  return(list(m = summary(m)))
}

analyze_block_60 <- function(data) {
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(data$x1 > 1)
  return(list(cnt = cnt))
}

analyze_block_61 <- function(data) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (data$x1 - mean(data$x1)) / sd(data$x1)
  return(list(z = z, sdz = 1))
}

# ... rest of the blocks ...
