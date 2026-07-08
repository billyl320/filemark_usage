# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  x3[sample(1:n, 20)] <- NA
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  hist(d$x2, breaks = 20)
}

analyze_block_9 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  hist(d$x3, breaks = 20)
}

analyze_block_14 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_17 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_18 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_20 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_21 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_22 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 3]
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x2, data = d))$coefficients[2, 3]
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x3, data = d))$coefficients[2, 3]
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 3]
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))$coefficients[2, 3]
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))$coefficients[2, 3]
}

analyze_block_29 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2, 3]
}

analyze_block_30 <- function(d) {
  sd(d$x1)
}

analyze_block_31 <- function(d) {
  sd(d$x2)
}

analyze_block_32 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
  mean(d$x1)
}

analyze_block_34 <- function(d) {
  mean(d$x2)
}

analyze_block_35 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_36 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_37 <- function(d) {
  quantile(d$y, 0.75)
}

analyze_block_38 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_39 <- function(d) {
  quantile(d$x1, 0.75)
}

analyze_block_40 <- function(d) {
  quantile(d$x2, 0.25)
}

analyze_block_41 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_42 <- function(d) {
  quantile(d$x3, 0.25, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  quantile(d$x3, 0.75, na.rm = TRUE)
}

analyze_block_44 <- function(d) {
  length(d$y[d$y > 0])
}

analyze_block_45 <- function(d) {
  length(d$x1[d$x1 > 0])
}

analyze_block_46 <- function(d) {
  length(d$x2[d$x2 > 0])
}

analyze_block_47 <- function(d) {
  length(d$x3[d$x3 > 0], na.rm = TRUE)
}

analyze_block_48 <- function(d) {
  length(d$y[d$y < 0])
}

analyze_block_49 <- function(d) {
  length(d$x1[d$x1 < 0])
}

analyze_block_50 <- function(d) {
  length(d$x2[d$x2 < 0])
}

analyze_block_51 <- function(d) {
  length(d$x3[d$x3 < 0], na.rm = TRUE)
}

analyze_block_52 <- function(d) {
  summary(d$y > 0)
}

analyze_block_53 <- function(d) {
  summary(d$x1 > 0)
}

analyze_block_54 <- function(d) {
  summary(d$x2 > 0)
}

analyze_block_55 <- function(d) {
  summary(d$x3 > 0, na.rm = TRUE)
}

analyze_block_56 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_57 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_58 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_59 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_60 <- function(d) {
  sd(d$x1)
}

analyze_block_61 <- function(d) {
  sd(d$x2)
}

analyze_block_62 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_63 <- function(d) {
  mean(d$x1)
}

analyze_block_64 <- function(d) {
  mean(d$x2)
}

analyze_block_65 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_67 <- function(d) {
  quantile(d$y, 0.75)
}

analyze_block_68 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_69 <- function(d) {
  quantile(d$x1, 0.75)
}

analyze_block_70 <- function(d) {
  quantile(d$x2, 0.25)
}

analyze_block_71 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_72 <- function(d) {
  quantile(d$x3, 0.25, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
  quantile(d$x3, 0.75, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
  length(d$y[d$y > 0])
}

analyze_block_75 <- function(d) {
  length(d$x1[d$x1 > 0])
}

analyze_block_76 <- function(d) {
  length(d$x2[d$x2 > 0])
}

analyze_block_77 <- function(d) {
  length(d$x3[d$x3 > 0], na.rm = TRUE)
}

analyze_block_78 <- function(d) {
  length(d$y[d$y < 0])
}

analyze_block_79 <- function(d) {
  length(d$x1[d$x1 < 0])
}

analyze_block_80 <- function(d) {
  length(d$x2[d$x2 < 0])
}

analyze_block_81 <- function(d) {
  length(d$x3[d$x3 < 0], na.rm = TRUE)
}

analyze_block_82 <- function(d) {
  summary(d$y > 0)
}

analyze_block_83 <- function(d) {
  summary(d$x1 > 0)
}

analyze_block_84 <- function(d) {
  summary(d$x2 > 0)
}

analyze_block_85 <- function(d) {
  summary(d$x3 > 0, na.rm = TRUE)
}

analyze_block_86 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_87 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_88 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_89 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_90 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Extract coefficients
  coefficients <- coef(model)
  
  # Return the coefficient for standardized x1
  return(coefficients["x1_std"])
}

analyze_block_91 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Extract coefficients
  coefficients <- coef(model)
  
  # Return the coefficient for standardized x1
  return(coefficients["x2"])
}

analyze_block_92 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Extract R-squared
  r_squared <- summary(model)$r.squared
  
  # Return R-squared
  return(r_squared)
}

analyze_block_93 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Extract residual standard error
  residual_se <- summary(model)$sigma
  
  # Return residual standard error
  return(residual_se)
}

analyze_block_94 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Extract p-value for x1
  p_value_x1 <- summary(model)$coefficients["x1_std", "Pr(>|t|)"]
  
  # Return p-value for x1
  return(p_value_x1)
}

analyze_block_95 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Extract p-value for x2
  p_value_x2 <- summary(model)$coefficients["x2", "Pr(>|t|)"]
  
  # Return p-value for x2
  return(p_value_x2)
}

analyze_block_96 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Calculate adjusted R-squared
  adj_r_squared <- summary(model)$adj.r.squared
  
  # Return adjusted R-squared
  return(adj_r_squared)
}

analyze_block_97 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Calculate F-statistic
  f_statistic <- summary(model)$fstatistic["F value"]
  
  # Return F-statistic
  return(f_statistic)
}

analyze_block_98 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Calculate degrees of freedom for the F-statistic
  df_fstatistic <- summary(model)$fstatistic["df"]
  
  # Return degrees of freedom for the F-statistic
  return(df_fstatistic)
}

analyze_block_99 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Calculate the number of observations
  n <- nrow(d)
  
  # Return the number of observations
  return(n)
}

analyze_block_100 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Fit linear model with standardized x1 and x2
  model <- lm(y ~ x1_std + x2, data = d)
  
  # Calculate the number of predictors
  k <- length(coef(model)) - 1
  
  # Return the number of predictors
  return(k)
}
