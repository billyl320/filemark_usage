# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # block 1: mean of y
  list(mean_y = mean(d$y))
}

analyze_block_2 <- function(d) {
  # block 2: sd of y
  list(sd_y = sd(d$y))
}

analyze_block_3 <- function(d) {
  # block 3: mean of x1
  list(mean_x1 = mean(d$x1))
}

analyze_block_4 <- function(d) {
  # block 4: sd of x1
  list(sd_x1 = sd(d$x1))
}

analyze_block_5 <- function(d) {
  # block 5: mean of x2
  list(mean_x2 = mean(d$x2))
}

analyze_block_6 <- function(d) {
  # block 6: sd of x2
  list(sd_x2 = sd(d$x2))
}

analyze_block_7 <- function(d) {
  # block 7: correlation between x1 and x2
  list(correlation = cor(d$x1, d$x2))
}

analyze_block_8 <- function(d) {
  # block 8: mean of x3
  list(mean_x3 = mean(d$x3))
}

analyze_block_9 <- function(d) {
  # block 9: sd of x3
  list(sd_x3 = sd(d$x3))
}

analyze_block_10 <- function(d) {
  # block 10: number of observations
  list(n = nrow(d))
}

analyze_block_11 <- function(d) {
  # block 11: number of missing values in x1
  list(n_missing_x1 = sum(is.na(d$x1)))
}

analyze_block_12 <- function(d) {
  # block 12: number of missing values in x2
  list(n_missing_x2 = sum(is.na(d$x2)))
}

analyze_block_13 <- function(d) {
  # block 13: number of missing values in x3
  list(n_missing_x3 = sum(is.na(d$x3)))
}

analyze_block_14 <- function(d) {
  # block 14: proportion of missing values in x1
  list(prop_missing_x1 = sum(is.na(d$x1))/nrow(d))
}

analyze_block_15 <- function(d) {
  # block 15: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_16 <- function(d) {
  # block 16: proportion of missing values in x2
  list(prop_missing_x2 = sum(is.na(d$x2))/nrow(d))
}

analyze_block_17 <- function(d) {
  # block 17: linear model with x2 included (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m))
}

analyze_block_18 <- function(d) {
  # block 18: compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_19 <- function(d) {
  # block 19: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_20 <- function(d) {
  # block 20: mean of y by group
  aggregate(y ~ d$group, data = d, FUN = mean)
}

analyze_block_21 <- function(d) {
  # block 21: sd of y by group
  aggregate(y ~ d$group, data = d, FUN = sd)
}

analyze_block_22 <- function(d) {
  # block 22: correlation between x1 and y
  list(correlation = cor(d$x1, d$y))
}

analyze_block_23 <- function(d) {
  # block 23: correlation between x2 and y
  list(correlation = cor(d$x2, d$y))
}

analyze_block_24 <- function(d) {
  # block 24: correlation between x3 and y
  list(correlation = cor(d$x3, d$y))
}

analyze_block_25 <- function(d) {
  # block 25: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_26 <- function(d) {
  # block 26: linear model with x2 included (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m))
}

analyze_block_27 <- function(d) {
  # block 27: compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  # block 28: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_29 <- function(d) {
  # block 29: mean of y by group
  aggregate(y ~ d$group, data = d, FUN = mean)
}

analyze_block_30 <- function(d) {
  # block 30: sd of y by group
  aggregate(y ~ d$group, data = d, FUN = sd)
}

analyze_block_31 <- function(d) {
  # block 31: correlation between x1 and y
  list(correlation = cor(d$x1, d$y))
}

analyze_block_32 <- function(d) {
  # block 32: correlation between x2 and y
  list(correlation = cor(d$x2, d$y))
}

analyze_block_33 <- function(d) {
  # block 33: correlation between x3 and y
  list(correlation = cor(d$x3, d$y))
}

analyze_block_34 <- function(d) {
  # block 34: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_35 <- function(d) {
  # block 35: linear model with x2 included (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m))
}

analyze_block_36 <- function(d) {
  # block 36: compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_37 <- function(d) {
  # block 37: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_38 <- function(d) {
  # block 38: mean of y by group
  aggregate(y ~ d$group, data = d, FUN = mean)
}

analyze_block_39 <- function(d) {
  # block 39: sd of y by group
  aggregate(y ~ d$group, data = d, FUN = sd)
}

analyze_block_40 <- function(d) {
  # block 40: correlation between x1 and y
  list(correlation = cor(d$x1, d$y))
}

analyze_block_41 <- function(d) {
  # block 41: correlation between x2 and y
  list(correlation = cor(d$x2, d$y))
}

analyze_block_42 <- function(d) {
  # block 42: correlation between x3 and y
  list(correlation = cor(d$x3, d$y))
}

analyze_block_43 <- function(d) {
  # block 43: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_44 <- function(d) {
  # block 44: linear model with x2 included (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m))
}

analyze_block_45 <- function(d) {
  # block 45: compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_46 <- function(d) {
  # block 46: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_47 <- function(d) {
  # block 47: mean of y by group
  aggregate(y ~ d$group, data = d, FUN = mean)
}

analyze_block_48 <- function(d) {
  # block 48: sd of y by group
  aggregate(y ~ d$group, data = d, FUN = sd)
}

analyze_block_49 <- function(d) {
  # block 49: correlation between x1 and y
  list(correlation = cor(d$x1, d$y))
}

analyze_block_50 <- function(d) {
  # block 50: correlation between x2 and y
  list(correlation = cor(d$x2, d$y))
}

analyze_block_51 <- function(d) {
  # block 51: correlation between x3 and y
  list(correlation = cor(d$x3, d$y))
}

analyze_block_52 <- function(d) {
  # block 52: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_53 <- function(d) {
  # block 53: linear model with x2 included (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m))
}

analyze_block_54 <- function(d) {
  # block 54: compute mean of x3 with na.rm = TRUE
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_55 <- function(d) {
  # block 55: standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1))/sd(d$x1)
  list(sdz = sd(z))
}

# ---- driver code ----
# You would call these functions with your data
# results <- list(
#   analyze_block_1(d),
#   analyze_block_2(d),
#   ...
#   analyze_block_55(d)
# )
