# ---- functions ----
analyze_block_1 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_3 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_4 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_5 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_6 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_7 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_9 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_10 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_11 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_12 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_13 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_14 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_15 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_17 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_18 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_19 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_20 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_21 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_22 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_23 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_25 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_26 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_27 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_29 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_31 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_33 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_34 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_35 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_37 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_38 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_39 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_40 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_41 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_42 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_43 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_44 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_45 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_46 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_47 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_48 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_49 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_50 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_51 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

analyze_block_52 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_53 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_54 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_55 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mu = mean(d$x3, na.rm = TRUE))
}

# ---- driver code ----
# You would need to define the 'make_data' function or use your existing data creation method
# d <- make_data()  # or however you create your data

# Example usage (uncomment when you have your data):
# results <- lapply(1:55, function(i) {
#   func_name <- paste0("analyze_block_", i)
#   func <- get(func_name)
#   func(d)
# })
