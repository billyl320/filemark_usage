# ---- helper functions ----
analyze_block_1 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_3 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_4 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_5 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_6 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_7 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_9 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_11 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_12 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_13 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_14 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_15 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_17 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_18 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_19 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_20 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_21 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_23 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_25 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_27 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_29 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_31 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_33 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_35 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_37 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_39 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_41 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_42 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_43 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_45 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_47 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_48 <- function(d) {
  # Changed from mean(d$x3) to mean(d$x3, na.rm = TRUE)
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_50 <- function(d) {
  # Changed from dividing by var(x1) to sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_51 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_52 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_53 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_54 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_56 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_58 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_60 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_61 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_62 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_63 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_64 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_66 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_67 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_68 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_69 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_70 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_71 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_72 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_73 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_74 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_75 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_76 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_77 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_78 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_79 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_80 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_81 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_82 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_83 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_84 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_85 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_86 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_87 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_88 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_89 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_90 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_91 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_92 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_93 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_94 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_95 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_96 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

analyze_block_97 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_98 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_99 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_100 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(mod), r2 = summary(mod)$r.squared)
}

# ---- driver code ----
# Create sample data
set.seed(123)
n <- 100
d <- data.frame(
  x1 = rnorm(n),
  x2 = rnorm(n),
  x3 = c(rnorm(n-5), rep(NA, 5)),  # Add some missing values
  y = rnorm(n)
)

# Run all blocks
results <- list()
for (i in 1:100) {
  results[[i]] <- do.call(paste0("analyze_block_", i), list(d))
}

# Print first few results to verify
print(results[1:5])
