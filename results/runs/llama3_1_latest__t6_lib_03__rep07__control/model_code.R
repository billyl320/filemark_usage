# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_58 <- {
  d$x1_stnd <- d$x1 / sd(d$x1)
  res_58 <- list(
    mean_x3 = mean(d$x3, na.rm = TRUE),
    sd_x1 = sd(d$x1_stnd),
    mean_y = mean(d$y)
  )
}

# Compute the mean of x3 with na.rm = TRUE so it is not NA
res_59 <- {
  res_59 <- list(
    mean_x3 = mean(d$x3, na.rm = TRUE),
    sd_x2 = sd(d$x2),
    mean_y = mean(d$y)
  )
}

# Include x2 in the linear model (y ~ x1 + x2) for this block
res_60 <- {
  m <- lm(y ~ x1 + x2, data = d)
  res_60 <- list(
    coef_m = coef(m),
    resid = residuals(m),
    r_sqr = summary(m)$r.squared,
    mean_x3 = mean(d$x3, na.rm = TRUE)
  )
}

# Include x2 in the linear model (y ~ x1 + x2) for this block
res_61 <- {
  m <- lm(y ~ x1 + x2, data = d)
  res_61 <- list(
    coef_m = coef(m),
    resid = residuals(m),
    r_sqr = summary(m)$r.squared,
    mean_x3 = mean(d$x3, na.rm = TRUE)
  )
}

# Compute the mean of x3 with na.rm = TRUE so it is not NA
res_62 <- {
  res_62 <- list(
    mean_x3 = mean(d$x3, na.rm = TRUE),
    sd_x2 = sd(d$x2),
    mean_y = mean(d$y)
  )
}
