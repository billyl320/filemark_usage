# ---- functions ----
analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_4 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_5 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_6 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_7 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_8 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_9 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_10 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_11 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_12 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_13 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_14 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_15 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_16 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_17 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_18 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_19 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_20 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_21 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_22 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_23 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_24 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_25 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_26 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_27 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_28 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_29 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_30 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_31 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_32 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_33 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_34 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_35 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_36 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_37 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_38 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_39 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_40 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_41 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_42 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_43 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_44 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_45 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_46 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_47 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_48 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_49 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_50 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_51 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_52 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_53 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_54 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_55 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_56 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_57 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_58 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_59 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_60 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_61 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_62 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_63 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_64 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_65 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_66 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_67 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_68 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_69 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_70 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_71 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_72 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_73 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_74 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_75 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_76 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_77 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_78 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_79 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_80 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_81 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_82 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_83 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_84 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_85 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_86 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_87 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_88 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_89 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_90 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_91 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_92 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_93 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_94 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_95 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_96 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_97 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_98 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

analyze_block_99 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_100 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared, coef = coef(m))
}

# You can now call these functions with a dataset to get the results
# For example:
# result1 <- analyze_data(data1)
# result2 <- analyze_data(data2)
# etc.
