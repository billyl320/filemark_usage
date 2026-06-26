# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  mean(d$x2)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_7 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_8 <- function(d) {
  mean(d$y)
}

analyze_block_9 <- function(d) {
  sd(d$y)
}

analyze_block_10 <- function(d) {
  hist(d$x1)
}

analyze_block_11 <- function(d) {
  hist(d$x2)
}

analyze_block_12 <- function(d) {
  hist(d$x3)
}

analyze_block_13 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_14 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_17 <- function(d) {
  aggregate(x1 ~ g, data = d, mean)
}

analyze_block_18 <- function(d) {
  aggregate(x2 ~ g, data = d, mean)
}

analyze_block_19 <- function(d) {
  aggregate(x3 ~ g, data = d, mean)
}

analyze_block_20 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_21 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_22 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_23 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_24 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_25 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_29 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_32 <- function(d) {
  d$x1_sq <- d$x1^2
  lm(y ~ x1_sq, data = d)
}

analyze_block_33 <- function(d) {
  d$x2_sq <- d$x2^2
  lm(y ~ x2_sq, data = d)
}

analyze_block_34 <- function(d) {
  d$x3_sq <- d$x3^2
  lm(y ~ x3_sq, data = d)
}

analyze_block_35 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  lm(y ~ x1_x2, data = d)
}

analyze_block_36 <- function(d) {
  d$x1_x3 <- d$x1 * d$x3
  lm(y ~ x1_x3, data = d)
}

analyze_block_37 <- function(d) {
  d$x2_x3 <- d$x2 * d$x3
  lm(y ~ x2_x3, data = d)
}

analyze_block_38 <- function(d) {
  d$x1_x2_x3 <- d$x1 * d$x2 * d$x3
  lm(y ~ x1_x2_x3, data = d)
}

analyze_block_39 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_40 <- function(d) {
  aggregate(y ~ g, data = d, sd)
}

analyze_block_41 <- function(d) {
  aggregate(x1 ~ g, data = d, mean)
}

analyze_block_42 <- function(d) {
  aggregate(x2 ~ g, data = d, mean)
}

analyze_block_43 <- function(d) {
  aggregate(x3 ~ g, data = d, mean)
}

analyze_block_44 <- function(d) {
  aggregate(x1 ~ g, data = d, sd)
}

analyze_block_45 <- function(d) {
  aggregate(x2 ~ g, data = d, sd)
}

analyze_block_46 <- function(d) {
  aggregate(x3 ~ g, data = d, sd)
}

analyze_block_47 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_48 <- function(d) {
  tapply(d$x1, d$g, mean)
}

analyze_block_49 <- function(d) {
  tapply(d$x2, d$g, mean)
}

analyze_block_50 <- function(d) {
  tapply(d$x3, d$g, mean)
}

analyze_block_51 <- function(d) {
  d$x1_centered <- d$x1 - mean(d$x1)
  sd(d$x1_centered)
}

analyze_block_52 <- function(d) {
  d$x2_centered <- d$x2 - mean(d$x2)
  sd(d$x2_centered)
}

analyze_block_53 <- function(d) {
  d$x3_centered <- d$x3 - mean(d$x3)
  sd(d$x3_centered)
}

analyze_block_54 <- function(d) {
  d$y_centered <- d$y - mean(d$y)
  sd(d$y_centered)
}

analyze_block_55 <- function(d) {
  lm(y ~ x1 * x2, data = d)
}

analyze_block_56 <- function(d) {
  lm(y ~ x1 * x3, data = d)
}

analyze_block_57 <- function(d) {
  lm(y ~ x2 * x3, data = d)
}

analyze_block_58 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_59 <- function(d) {
  lm(y ~ x1 * x2 * x3, data = d)
}

analyze_block_60 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1:x2 + x1:x3 + x2:x3 + x1:x2:x3, data = d))
}

# Modified blocks to address the requirements:

analyze_block_61 <- function(d) {
  sum(d$x1 > 0) # Count of x1 values greater than 0
}

analyze_block_62 <- function(d) {
  mean(d$x1[d$x1 > 0]) # Mean of x1 values greater than 0
}

analyze_block_63 <- function(d) {
  aggregate(y ~ g, data = d, mean) # Mean of y grouped by g
}

analyze_block_64 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std) # Standard deviation of standardized x1, should be 1
}

analyze_block_65 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_66 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_67 <- function(d) {
  # Count of x1 values greater than 0
  sum(d$x1 > 0)
}

analyze_block_68 <- function(d) {
  # Mean of y grouped by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_69 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(d$x1_std) # Standard deviation of standardized x1, should be 1
}

analyze_block_70 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

# ---- main ----

set.seed(123)
d <- make_data()

# Run all analysis blocks
results <- list()
for (i in 1:70) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print results (optional)
# for (i in 1:length(results)) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
#   print("---")
# }
