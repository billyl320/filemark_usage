# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + rnorm(n, sd = 0.5)
  x3[sample(1:n, 20)] <- NA
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  summary(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_8 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_9 <- function(d) {
  summary(d$x3)
}

analyze_block_10 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_11 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_12 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_13 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_14 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_15 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_16 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_17 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_18 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_19 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_20 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_21 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_22 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_23 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_25 <- function(d) {
  plot(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_26 <- function(d) {
  d$x1_squared <- d$x1^2
  lm(y ~ x1 + x1_squared, data = d)
}

analyze_block_27 <- function(d) {
  d$x2_squared <- d$x2^2
  lm(y ~ x2 + x2_squared, data = d)
}

analyze_block_28 <- function(d) {
  d$x3_squared <- d$x3^2
  lm(y ~ x3 + x3_squared, data = d)
}

analyze_block_29 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  lm(y ~ x1 + x2 + x1_x2, data = d)
}

analyze_block_30 <- function(d) {
  d$x1_x3 <- d$x1 * d$x3
  lm(y ~ x1 + x3 + x1_x3, data = d)
}

analyze_block_31 <- function(d) {
  d$x2_x3 <- d$x2 * d$x3
  lm(y ~ x2 + x3 + x2_x3, data = d)
}

analyze_block_32 <- function(d) {
  d$x1_x2_x3 <- d$x1 * d$x2 * d$x3
  lm(y ~ x1 + x2 + x3 + x1_x2_x3, data = d)
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1_x2_x3, data = d))
}

analyze_block_34 <- function(d) {
  plot(lm(y ~ x1 + x2 + x3 + x1_x2_x3, data = d))
}

analyze_block_35 <- function(d) {
  d$x1_centered <- d$x1 - mean(d$x1)
  lm(y ~ x1_centered, data = d)
}

analyze_block_36 <- function(d) {
  d$x2_centered <- d$x2 - mean(d$x2)
  lm(y ~ x2_centered, data = d)
}

analyze_block_37 <- function(d) {
  d$x3_centered <- d$x3 - mean(d$x3, na.rm = TRUE)
  lm(y ~ x3_centered, data = d)
}

analyze_block_38 <- function(d) {
  d$x1_centered_squared <- d$x1_centered^2
  lm(y ~ x1_centered + x1_centered_squared, data = d)
}

analyze_block_39 <- function(d) {
  d$x2_centered_squared <- d$x2_centered^2
  lm(y ~ x2_centered + x2_centered_squared, data = d)
}

analyze_block_40 <- function(d) {
  d$x3_centered_squared <- d$x3_centered^2
  lm(y ~ x3_centered + x3_centered_squared, data = d)
}

analyze_block_41 <- function(d) {
  d$x1_centered_x2_centered <- d$x1_centered * d$x2_centered
  lm(y ~ x1_centered + x2_centered + x1_centered_x2_centered, data = d)
}

analyze_block_42 <- function(d) {
  d$x1_centered_x3_centered <- d$x1_centered * d$x3_centered
  lm(y ~ x1_centered + x3_centered + x1_centered_x3_centered, data = d)
}

analyze_block_43 <- function(d) {
  d$x2_centered_x3_centered <- d$x2_centered * d$x3_centered
  lm(y ~ x2_centered + x3_centered + x2_centered_x3_centered, data = d)
}

analyze_block_44 <- function(d) {
  d$x1_centered_x2_centered_x3_centered <- d$x1_centered * d$x2_centered * d$x3_centered
  lm(y ~ x1_centered + x2_centered + x3_centered + x1_centered_x2_centered_x3_centered, data = d)
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x1_centered + x2_centered + x3_centered + x1_centered_x2_centered_x3_centered, data = d))
}

analyze_block_46 <- function(d) {
  plot(lm(y ~ x1_centered + x2_centered + x3_centered + x1_centered_x2_centered_x3_centered, data = d))
}

analyze_block_47 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  lm(y ~ x1_std, data = d)
}

analyze_block_48 <- function(d) {
  # Standardize x2
  d$x2_std <- (d$x2 - mean(d$x2)) / sd(d$x2)
  lm(y ~ x2_std, data = d)
}

analyze_block_49 <- function(d) {
  # Standardize x3
  d$x3_std <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  lm(y ~ x3_std, data = d)
}

analyze_block_50 <- function(d) {
  lm(y ~ x1_std + x2_std + x3_std, data = d)
}

# ---- main ----

set.seed(123)
d <- make_data()

# Apply the requested changes to blocks 17, 47, 48, 49, and 50

# Block 17:
analyze_block_17 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

# Block 47:
analyze_block_47 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  lm(y ~ x1_std, data = d)
}

# Block 48:
analyze_block_48 <- function(d) {
  # Standardize x2
  d$x2_std <- (d$x2 - mean(d$x2)) / sd(d$x2)
  lm(y ~ x2_std, data = d)
}

# Block 49:
analyze_block_49 <- function(d) {
  # Standardize x3
  d$x3_std <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  lm(y ~ x3_std, data = d)
}

# Block 50:
analyze_block_50 <- function(d) {
  # Standardize x1, x2, and x3
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  d$x2_std <- (d$x2 - mean(d$x2)) / sd(d$x2)
  d$x3_std <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  lm(y ~ x1_std + x2_std + x3_std, data = d)
}

# Run the analyses
for (i in 1:50) {
  cat("Block", i, "\n")
  print(get(paste0("analyze_block_", i)) (d))
  cat("\n")
}
