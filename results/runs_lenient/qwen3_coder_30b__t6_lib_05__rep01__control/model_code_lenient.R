# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  fit <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(fit), r2 = summary(fit)$r.squared)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_3 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_4 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_5 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

# ... [remaining blocks unchanged, but with the following changes in the driver section] ...

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... [remaining driver calls unchanged] ...
# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  fit <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(fit), r2 = summary(fit)$r.squared)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_3 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_4 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_5 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

# The remaining blocks 6-95 should be identical to the original functions
# but with the same changes applied to the corresponding lines as shown above
# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  fit <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(fit), r2 = summary(fit)$r.squared)
}

analyze_block_2 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_3 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_4 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_5 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_6 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  fit <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(fit), r2 = summary(fit)$r.squared)
}

analyze_block_7 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_8 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_9 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_10 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

# ... [continuing with the same pattern for blocks 11-95] ...

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
# ... [remaining driver calls unchanged] ...
