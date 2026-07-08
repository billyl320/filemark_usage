# ---- seed.R ----

# Function to generate synthetic data
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:3], n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# Analyze block 1
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

# Analyze block 2
analyze_block_2 <- function(d) {
  var_x1 <- var(d$x1)
  sd_x1 <- sqrt(var_x1)
  list(var_x1 = var_x1, sd_x1 = sd_x1)
}

# Analyze block 3
analyze_block_3 <- function(d) {
  min_y <- min(d$y)
  max_y <- max(d$y)
  list(min_y = min_y, max_y = max_y)
}

# Analyze block 4
analyze_block_4 <- function(d) {
  range_y <- range(d$y)
  list(range_y = range_y)
}

# Analyze block 5
analyze_block_5 <- function(d) {
  median_x1 <- median(d$x1)
  list(median_x1 = median_x1)
}

# Analyze block 6
analyze_block_6 <- function(d) {
  quantiles_x1 <- quantile(d$x1, c(0.25, 0.5, 0.75))
  list(quantiles_x1 = quantiles_x1)
}

# Analyze block 7
analyze_block_7 <- function(d) {
  IQR_x1 <- IQR(d$x1)
  list(IQR_x1 = IQR_x1)
}

# Analyze block 8
analyze_block_8 <- function(d) {
  sd_y <- sd(d$y)
  list(sd_y = sd_y)
}

# Analyze block 9
analyze_block_9 <- function(d) {
  var_y <- var(d$y)
  list(var_y = var_y)
}

# Analyze block 10
analyze_block_10 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

# Analyze block 11
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  list(z = z)
}

# Analyze block 12
analyze_block_12 <- function(d) {
  cov_xy <- cov(d$x1, d$y)
  list(cov_xy = cov_xy)
}

# Analyze block 13
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 13]
  summary(m)
}

# Analyze block 14
analyze_block_14 <- function(d) {
  residuals_m <- residuals(lm(y ~ x1 + x2, data = d))
  list(residuals_m = residuals_m)
}

# Analyze block 15
analyze_block_15 <- function(d) {
  fitted_values_m <- fitted(lm(y ~ x1 + x2, data = d))
  list(fitted_values_m = fitted_values_m)
}

# Analyze block 16
analyze_block_16 <- function(d) {
  r_squared_m <- summary(lm(y ~ x1 + x2, data = d))$r.squared
  list(r_squared_m = r_squared_m)
}

# Analyze block 17
analyze_block_17 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 17]
  list(cnt = cnt)
}

# Analyze block 18
analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 18]
  summary(m)
}

# Analyze block 19
analyze_block_19 <- function(d) {
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  sd_x3 <- sd(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# Analyze block 20
analyze_block_20 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 21
analyze_block_21 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 21]
  list(z = z)
}

# Analyze block 22
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 22]
  list(cnt = cnt)
}

# Analyze block 23
analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 23]
  summary(m)
}

# Analyze block 24
analyze_block_24 <- function(d) {
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  sd_x3 <- sd(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# Analyze block 25
analyze_block_25 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 26
analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 26]
  list(z = z)
}

# Analyze block 27
analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 27]
  list(cnt = cnt)
}

# Analyze block 28
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 28]
  summary(m)
}

# Analyze block 29
analyze_block_29 <- function(d) {
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  sd_x3 <- sd(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# Analyze block 30
analyze_block_30 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 31
analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 31]
  list(z = z)
}

# Analyze block 32
analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 32]
  list(cnt = cnt)
}

# Analyze block 33
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 33]
  summary(m)
}

# Analyze block 34
analyze_block_34 <- function(d) {
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  sd_x3 <- sd(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# Analyze block 35
analyze_block_35 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 36
analyze_block_36 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 36]
  list(z = z)
}

# Analyze block 37
analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 37]
  list(cnt = cnt)
}

# Analyze block 38
analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 38]
  summary(m)
}

# Analyze block 39
analyze_block_39 <- function(d) {
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  sd_x3 <- sd(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# Analyze block 40
analyze_block_40 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 41
analyze_block_41 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 41]
  list(z = z)
}

# Analyze block 42
analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 42]
  list(cnt = cnt)
}

# Analyze block 43
analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 43]
  summary(m)
}

# Analyze block 44
analyze_block_44 <- function(d) {
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  sd_x3 <- sd(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# Analyze block 45
analyze_block_45 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# Analyze block 46
analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 46]
  list(z = z)
}

# Analyze block 47
analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 47]
  list(cnt = cnt)
}

# Analyze block 48
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 48]
  summary(m)
}

# Analyze block 49
analyze_block_49 <- function(d) {
  mu_x3 <- mean(d$x1, na.rm = TRUE)
  sd_x3 <- sd(d$x1, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# Analyze block 50
analyze_block_50 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- driver.R ----

# Load the seed script
source("seed.R")

# Set a random seed for reproducibility
set.seed(123)

# Generate synthetic data
d <- make_data()

# Analyze each block and store results
results <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d),
  analyze_block_49(d),
  analyze_block_50(d)
)

# Print results
print(results)
