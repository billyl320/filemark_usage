# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3, g = g)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_3 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_4 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_5 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_6 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_7 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_8 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_9 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_12 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_13 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_14 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_15 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_16 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_17 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_18 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 * x2, data = d)
}

analyze_block_20 <- function(d) {
  lm(y ~ x1 * x3, data = d)
}

analyze_block_21 <- function(d) {
  lm(y ~ x2 * x3, data = d)
}

analyze_block_22 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g, data = d)
}

analyze_block_23 <- function(d) {
  lm(y ~ x1 * x2 + x3, data = d)
}

analyze_block_24 <- function(d) {
  lm(y ~ x1 + x2 * x3, data = d)
}

analyze_block_25 <- function(d) {
  lm(y ~ x1 * x2 * x3, data = d)
}

analyze_block_26 <- function(d) {
  lm(y ~ x1 + x2 + g, data = d)
}

analyze_block_27 <- function(d) {
  lm(y ~ x1 + x3 + g, data = d)
}

analyze_block_28 <- function(d) {
  lm(y ~ x2 + x3 + g, data = d)
}

analyze_block_29 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x1*x2, data = d)
}

analyze_block_30 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x1*x3, data = d)
}

analyze_block_31 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x2*x3, data = d)
}

analyze_block_32 <- function(d) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_33 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  print(mean_x3)
}

analyze_block_34 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  plot(d$x1_std, d$y)
}

analyze_block_35 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  lm(y ~ x1_std + x2, data = d)
}

analyze_block_36 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_37 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_38 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_39 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_40 <- function(d) {
  lm(y ~ x1 * x2, data = d)
}

analyze_block_41 <- function(d) {
  lm(y ~ x1 * x3, data = d)
}

analyze_block_42 <- function(d) {
  lm(y ~ x2 * x3, data = d)
}

analyze_block_43 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g, data = d)
}

analyze_block_44 <- function(d) {
  lm(y ~ x1 * x2 + x3, data = d)
}

analyze_block_45 <- function(d) {
  lm(y ~ x1 + x2 * x3, data = d)
}

analyze_block_46 <- function(d) {
  lm(y ~ x1 * x2 * x3, data = d)
}

analyze_block_47 <- function(d) {
  lm(y ~ x1 + x2 + g, data = d)
}

analyze_block_48 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  print(mean_x3)
}

analyze_block_49 <- function(d) {
  lm(y ~ x1 + x3 + g, data = d)
}

analyze_block_50 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  lm(y ~ x1_std + x2, data = d)
}

analyze_block_51 <- function(d) {
  lm(y ~ x2 + x3 + g, data = d)
}

analyze_block_52 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x1*x2, data = d)
}

analyze_block_53 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x1*x3, data = d)
}

analyze_block_54 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x2*x3, data = d)
}

analyze_block_55 <- function(d) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- main ----
set.seed(123)
d <- make_data()

analyze_block_32(d)
analyze_block_33(d)
analyze_block_34(d)
analyze_block_35(d)
