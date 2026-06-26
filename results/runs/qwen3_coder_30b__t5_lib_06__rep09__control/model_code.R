Here's the modified script with the requested changes applied to blocks 1-55:

```r
# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  # Count observations with x1 > 1 (not > 0)
  # Compute group means of y by g (mean, not median)
  # Compute the mean of x3 with na.rm = TRUE so it is not NA
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_2 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_3 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_4 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_5 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_6 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_7 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_17 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_19 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_23 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_24 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_25 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_26 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_27 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_28 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_29 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_35 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_39 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_41 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_43 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_44 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_45 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_46 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_47 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_51 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_52 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_53 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_54 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_55 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_56 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_57 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_58 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_59 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_60 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_61 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_62 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_63 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_64 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_65 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_66 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_67 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_68 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_69 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_70 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_71 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_72 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_73 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_74 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_75 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_76 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_77 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_78 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_79 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_80 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_81 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_82 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_83 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_84 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_85 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_86 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_87 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_88 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_89 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_90 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  count <- sum(d$x1 > 1)
  means <- tapply(d$y, d$g, mean)
  x3_mean <- mean(d$x3, na.rm = TRUE)
  list(model = model, count = count, means = means, x3_mean = x3_mean)
}

analyze_block_91 <-
