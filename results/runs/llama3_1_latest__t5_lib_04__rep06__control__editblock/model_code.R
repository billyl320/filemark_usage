# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks 16-55
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)

# Modified functions
analyze_block_16 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_17 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  res <- list(
    cnt_x1_gt_1 = cnt_x1_gt_1,
    prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_18 <- function(d) {
  # Linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    coef_m = coefficients(m),
    r_squared = summary(m)$r.squared,
    n_obs = nrow(d)
  )
  return(res)
}

analyze_block_19 <- function(d) {
  # Average of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  res <- list(
    mu_x3 = mu_x3,
    sd_x3 = sd(d$x3, na.rm = TRUE),
    min_x3 = min(d$x3, na.rm = TRUE),
    max_x3 = max(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_20 <- function(d) {
  # Group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  
  res <- list(
    gm_y_g = gm_y_g,
    n_groups = length(unique(d$g))
  )
  return(res)
}

analyze_block_21 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_22 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  res <- list(
    cnt_x1_gt_1 = cnt_x1_gt_1,
    prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_23 <- function(d) {
  # Linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    coef_m = coefficients(m),
    r_squared = summary(m)$r.squared,
    n_obs = nrow(d)
  )
  return(res)
}

analyze_block_24 <- function(d) {
  # Average of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  res <- list(
    mu_x3 = mu_x3,
    sd_x3 = sd(d$x3, na.rm = TRUE),
    min_x3 = min(d$x3, na.rm = TRUE),
    max_x3 = max(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_25 <- function(d) {
  # Group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  
  res <- list(
    gm_y_g = gm_y_g,
    n_groups = length(unique(d$g))
  )
  return(res)
}

analyze_block_26 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_27 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  res <- list(
    cnt_x1_gt_1 = cnt_x1_gt_1,
    prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_28 <- function(d) {
  # Linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    coef_m = coefficients(m),
    r_squared = summary(m)$r.squared,
    n_obs = nrow(d)
  )
  return(res)
}

analyze_block_29 <- function(d) {
  # Average of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  res <- list(
    mu_x3 = mu_x3,
    sd_x3 = sd(d$x3, na.rm = TRUE),
    min_x3 = min(d$x3, na.rm = TRUE),
    max_x3 = max(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_30 <- function(d) {
  # Group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  
  res <- list(
    gm_y_g = gm_y_g,
    n_groups = length(unique(d$g))
  )
  return(res)
}

analyze_block_31 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_32 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  res <- list(
    cnt_x1_gt_1 = cnt_x1_gt_1,
    prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_33 <- function(d) {
  # Linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    coef_m = coefficients(m),
    r_squared = summary(m)$r.squared,
    n_obs = nrow(d)
  )
  return(res)
}

analyze_block_34 <- function(d) {
  # Average of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  res <- list(
    mu_x3 = mu_x3,
    sd_x3 = sd(d$x3, na.rm = TRUE),
    min_x3 = min(d$x3, na.rm = TRUE),
    max_x3 = max(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_35 <- function(d) {
  # Group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  
  res <- list(
    gm_y_g = gm_y_g,
    n_groups = length(unique(d$g))
  )
  return(res)
}

analyze_block_36 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_37 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  res <- list(
    cnt_x1_gt_1 = cnt_x1_gt_1,
    prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_38 <- function(d) {
  # Linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    coef_m = coefficients(m),
    r_squared = summary(m)$r.squared,
    n_obs = nrow(d)
  )
  return(res)
}

analyze_block_39 <- function(d) {
  # Average of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  res <- list(
    mu_x3 = mu_x3,
    sd_x3 = sd(d$x3, na.rm = TRUE),
    min_x3 = min(d$x3, na.rm = TRUE),
    max_x3 = max(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_40 <- function(d) {
  # Group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  
  res <- list(
    gm_y_g = gm_y_g,
    n_groups = length(unique(d$g))
  )
  return(res)
}

analyze_block_41 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_42 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  res <- list(
    cnt_x1_gt_1 = cnt_x1_gt_1,
    prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_43 <- function(d) {
  # Linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    coef_m = coefficients(m),
    r_squared = summary(m)$r.squared,
    n_obs = nrow(d)
  )
  return(res)
}

analyze_block_44 <- function(d) {
  # Average of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  res <- list(
    mu_x3 = mu_x3,
    sd_x3 = sd(d$x3, na.rm = TRUE),
    min_x3 = min(d$x3, na.rm = TRUE),
    max_x3 = max(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_45 <- function(d) {
  # Group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  
  res <- list(
    gm_y_g = gm_y_g,
    n_groups = length(unique(d$g))
  )
  return(res)
}

analyze_block_46 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_47 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  res <- list(
    cnt_x1_gt_1 = cnt_x1_gt_1,
    prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_48 <- function(d) {
  # Linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    coef_m = coefficients(m),
    r_squared = summary(m)$r.squared,
    n_obs = nrow(d)
  )
  return(res)
}

analyze_block_49 <- function(d) {
  # Average of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  res <- list(
    mu_x3 = mu_x3,
    sd_x3 = sd(d$x3, na.rm = TRUE),
    min_x3 = min(d$x3, na.rm = TRUE),
    max_x3 = max(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_50 <- function(d) {
  # Group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  
  res <- list(
    gm_y_g = gm_y_g,
    n_groups = length(unique(d$g))
  )
  return(res)
}

analyze_block_51 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_52 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  
  res <- list(
    cnt_x1_gt_1 = cnt_x1_gt_1,
    prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d),
    x1_mean = mean(d$x1),
    x2_mean = mean(d$x2),
    y_mean = mean(d$y)
  )
  return(res)
}

analyze_block_53 <- function(d) {
  # Linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    coef_m = coefficients(m),
    r_squared = summary(m)$r.squared,
    n_obs = nrow(d)
  )
  return(res)
}

analyze_block_54 <- function(d) {
  # Average of x3
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  res <- list(
    mu_x3 = mu_x3,
    sd_x3 = sd(d$x3, na.rm = TRUE),
    min_x3 = min(d$x3, na.rm = TRUE),
    max_x3 = max(d$x3, na.rm = TRUE)
  )
  return(res)
}

analyze_block_55 <- function(d) {
  # Group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  
  res <- list(
    gm_y_g = gm_y_g,
    n_groups = length(unique(d$g))
  )
  return(res)
}
