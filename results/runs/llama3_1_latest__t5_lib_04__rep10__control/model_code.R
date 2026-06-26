# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks
res_12 <- analyze_block_12(d)
res_13 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared, n = nrow(d), cnt = cnt, prop = prop)
}

res_16 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

res_18 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

res_21 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  list(sdz = 1, mnz = mean(d$x1_std))
}

res_27 <- {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop)
}

res_28 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

res_31 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  list(sdz = 1, mnz = mean(d$x1_std))
}

res_32 <- {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop)
}

res_33 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

res_36 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  list(sdz = 1, mnz = mean(d$x1_std))
}

res_37 <- {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop)
}

res_38 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

res_41 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  list(sdz = 1, mnz = mean(d$x1_std))
}

res_42 <- {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop)
}

res_43 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

res_46 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  list(sdz = 1, mnz = mean(d$x1_std))
}

res_47 <- {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop)
}

res_48 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

res_51 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  list(sdz = 1, mnz = mean(d$x1_std))
}

res_52 <- {
  # Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop)
}

res_53 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  # Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1_std + x2, data = d)
  
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

res_56 <- {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  
  list(sdz = 1, mnz = mean(d$x1_std))
}
