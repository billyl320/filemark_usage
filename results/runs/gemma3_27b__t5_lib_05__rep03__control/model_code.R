# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 1)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  cor(d[, c("y", "x1")])
}

analyze_block_3 <- function(d) {
  cor(d[, c("y", "x2")])
}

analyze_block_4 <- function(d) {
  cor(d[, c("y", "x3")])
}

analyze_block_5 <- function(d) {
  mean(d$y)
}

analyze_block_6 <- function(d) {
  sd(d$y)
}

analyze_block_7 <- function(d) {
  table(d$g)
}

analyze_block_8 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_9 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_10 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_11 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_12 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_13 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_14 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_15 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_16 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_17 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_18 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_19 <- function(d) {
  hist(d$y)
}

analyze_block_20 <- function(d) {
  hist(d$x1)
}

analyze_block_21 <- function(d) {
  hist(d$x2)
}

analyze_block_22 <- function(d) {
  hist(d$x3)
}

analyze_block_23 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_24 <- function(d) {
  boxplot(x1 ~ g, data = d)
}

analyze_block_25 <- function(d) {
  boxplot(x2 ~ g, data = d)
}

analyze_block_26 <- function(d) {
  boxplot(x3 ~ g, data = d)
}

analyze_block_27 <- function(d) {
  # two-predictor linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_28 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_30 <- function(d) {
  # two-predictor linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_31 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_32 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_33 <- function(d) {
  # two-predictor linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_34 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_36 <- function(d) {
  # two-predictor linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_37 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_39 <- function(d) {
  # two-predictor linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_40 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_41 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_42 <- function(d) {
  # two-predictor linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_43 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_44 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_45 <- function(d) {
  # two-predictor linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_46 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_47 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_48 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_49 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

analyze_block_50 <- function(d) {
  # two-predictor linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_51 <- function(d) {
  # mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_52 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std)
}

# ---- main ----
d <- make_data()

# Run all analysis blocks
for (i in 1:52) {
  cat("Running block", i, "\n")
  result <- get(paste0("analyze_block_", i))(d)
  print(result)
  cat("\n")
}
