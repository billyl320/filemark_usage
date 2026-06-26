# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_5 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients
}

analyze_block_6 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients
}

analyze_block_7 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_8 <- function(d) {
  table(d$g)
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x1 + g, data = d)
  summary(model)$coefficients
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x2 + g, data = d)
  summary(model)$coefficients
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x1 * g, data = d)
  summary(model)$coefficients
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x2 * g, data = d)
  summary(model)$coefficients
}

analyze_block_13 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_14 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)$coefficients
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_17 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_19 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 * g, data = d)
  summary(model)$coefficients
}

analyze_block_21 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model <- lm(y ~ x1_x2, data = d)
  summary(model)$coefficients
}

analyze_block_22 <- function(d) {
  d$x1_x3 <- d$x1 * d$x3
  model <- lm(y ~ x1_x3, data = d)
  summary(model)$coefficients
}

analyze_block_23 <- function(d) {
  d$x2_x3 <- d$x2 * d$x3
  model <- lm(y ~ x2_x3, data = d)
  summary(model)$coefficients
}

analyze_block_24 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1_sq, data = d)
  summary(model)$coefficients
}

analyze_block_25 <- function(d) {
  d$x2_sq <- d$x2^2
  model <- lm(y ~ x2_sq, data = d)
  summary(model)$coefficients
}

analyze_block_26 <- function(d) {
  d$x3_sq <- d$x3^2
  model <- lm(y ~ x3_sq, data = d)
  summary(model)$coefficients
}

analyze_block_27 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_28 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  model <- lm(y ~ x1_std, data = d)
  summary(model)$coefficients
}

analyze_block_29 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mean(d$x3, na.rm = TRUE)
}

analyze_block_30 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  d$x1_std <- d$x1 / sd(d$x1)
  model <- lm(y ~ x1_std + x2, data = d)
  summary(model)$coefficients
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 * g, data = d)
  summary(model)$coefficients
}

analyze_block_34 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model <- lm(y ~ x1_x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_35 <- function(d) {
  d$x1_x3 <- d$x1 * d$x3
  model <- lm(y ~ x1_x3 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_36 <- function(d) {
  d$x2_x3 <- d$x2 * d$x3
  model <- lm(y ~ x2_x3 + x1, data = d)
  summary(model)$coefficients
}

analyze_block_37 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1_sq + x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_38 <- function(d) {
  d$x2_sq <- d$x2^2
  model <- lm(y ~ x2_sq + x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_39 <- function(d) {
  d$x3_sq <- d$x3^2
  model <- lm(y ~ x3_sq + x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_41 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 * g, data = d)
  summary(model)$coefficients
}

analyze_block_42 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model <- lm(y ~ x1_x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_43 <- function(d) {
  d$x1_x3 <- d$x1 * d$x3
  model <- lm(y ~ x1_x3 + x2 + g, data = d)
  summary(model)$coefficients
}

analyze_block_44 <- function(d) {
  d$x2_x3 <- d$x2 * d$x3
  model <- lm(y ~ x2_x3 + x1 + g, data = d)
  summary(model)$coefficients
}

analyze_block_45 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1_sq + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_46 <- function(d) {
  d$x2_sq <- d$x2^2
  model <- lm(y ~ x2_sq + x1 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_47 <- function(d) {
  d$x3_sq <- d$x3^2
  model <- lm(y ~ x3_sq + x1 + x2 + g, data = d)
  summary(model)$coefficients
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 * g, data = d)
  summary(model)$coefficients
}

analyze_block_50 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model <- lm(y ~ x1_x2 + x3 + g, data = d)
  summary(model)$coefficients
}

# ---- main ----
set.seed(123)
d <- make_data()

# Print results for each block
for (i in 1:50) {
  cat("Block", i, "\n")
  print(get(paste0("analyze_block_", i)))(d)
  cat("\n")
}
