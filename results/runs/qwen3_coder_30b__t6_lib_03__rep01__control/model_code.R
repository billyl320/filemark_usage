# ---- helper functions ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2*x1 + 3*x2 + rnorm(n, 0, 0.5)
  x3 <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, y = y, x3 = x3)
}

analyze_block_1 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_3 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_4 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_5 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_6 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_7 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_9 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_10 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_11 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_12 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_14 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_15 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_17 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_18 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_19 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_20 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_21 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_22 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_23 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_24 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_26 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_27 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_29 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_31 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_32 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_34 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_37 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_38 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_39 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_41 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_42 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_43 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_44 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_45 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_46 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_47 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_48 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_49 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_50 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_51 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_52 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_53 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_54 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_55 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_56 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_57 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_58 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_59 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_60 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_61 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_62 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_63 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_64 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_65 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_66 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_67 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_68 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_69 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_70 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_71 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_72 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_73 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_74 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_75 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_76 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_77 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_78 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_79 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_80 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_81 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_82 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_83 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_84 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_85 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_86 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_87 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_88 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_89 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_90 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_91 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_92 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_93 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_94 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_95 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_96 <- function(d) {
  # standardize x1
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_97 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_98 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_99 <- function(d) {
  # include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(resid(m)^2)), r2 = summary(m)$r.squared)
}

analyze_block_100 <- function(d) {
  # compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
