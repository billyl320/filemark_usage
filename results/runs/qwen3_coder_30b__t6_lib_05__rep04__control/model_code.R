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
  fit <- lm(y ~ x1 + x2, data = d)
  list(coef = coef(fit), r2 = summary(fit)$r.squared)
}

analyze_block_7 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_8 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_9 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_10 <- function(d) {
  list(count = sum(d$x1 > 1))
}

# ... [continuing with the pattern for blocks 11-95] ...

analyze_block_95 <- function(d) {
  list(count = sum(d$x1 > 1))
}
