# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rpois(n, 5)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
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
  table(d$g)
}

analyze_block_5 <- function(d) {
  mean(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_8 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_9 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_10 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2 + g, data = d)
  summary(model)
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 + x3 + g, data = d)
  summary(model)
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x2 + x3 + g, data = d)
  summary(model)
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)
}

analyze_block_17 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_19 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ g, data = d)
  summary(model)
}

analyze_block_22 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_23 <- function(d) {
  aggregate(y ~ g, data = d, sd)
}

analyze_block_24 <- function(d) {
  aggregate(x1 ~ g, data = d, mean)
}

analyze_block_25 <- function(d) {
  aggregate(x1 ~ g, data = d, sd)
}

analyze_block_26 <- function(d) {
  aggregate(x2 ~ g, data = d, mean)
}

analyze_block_27 <- function(d) {
  aggregate(x2 ~ g, data = d, sd)
}

analyze_block_28 <- function(d) {
  aggregate(x3 ~ g, data = d, mean, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  aggregate(x3 ~ g, data = d, sd, na.rm = TRUE)
}

analyze_block_30 <- function(d) {
  model <- lm(x1 ~ y + g, data = d)
  summary(model)
}

analyze_block_31 <- function(d) {
  model <- lm(x2 ~ y + g, data = d)
  summary(model)
}

analyze_block_32 <- function(d) {
  model <- lm(x3 ~ y + g, data = d)
  summary(model)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)
}

analyze_block_35 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 * g, data = d)
  summary(model)
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x2 * g, data = d)
  summary(model)
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x3 * g, data = d)
  summary(model)
}

analyze_block_39 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g + x1:x2, data = d)
  summary(model)
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g + x1:x3, data = d)
  summary(model)
}

analyze_block_41 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g + x2:x3, data = d)
  summary(model)
}

analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g + x1:g, data = d)
  summary(model)
}

analyze_block_43 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g + x2:g, data = d)
  summary(model)
}

analyze_block_44 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g + x3:g, data = d)
  summary(model)
}

analyze_block_45 <- function(d) {
  hist(d$y)
}

analyze_block_46 <- function(d) {
  hist(d$x1)
}

analyze_block_47 <- function(d) {
  hist(d$x2)
}

analyze_block_48 <- function(d) {
  hist(d$x3, na.rm = TRUE)
}

analyze_block_49 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_50 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_51 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_52 <- function(d) {
  plot(d$x1, d$y, col = d$g)
}

analyze_block_53 <- function(d) {
  plot(d$x2, d$y, col = d$g)
}

analyze_block_54 <- function(d) {
  plot(d$x3, d$y, col = d$g)
}

analyze_block_55 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_56 <- function(d) {
  boxplot(x1 ~ g, data = d)
}

analyze_block_57 <- function(d) {
  boxplot(x2 ~ g, data = d)
}

analyze_block_58 <- function(d) {
  boxplot(x3 ~ g, data = d, na.rm = TRUE)
}

analyze_block_59 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_60 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

# Modified functions to address the requirements
analyze_block_61 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_62 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

analyze_block_63 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sum(d$x1_std > 1)
}

analyze_block_64 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sum(d$x1_std > 1) / nrow(d)
}

analyze_block_65 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_66 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

analyze_block_67 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_68 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

analyze_block_69 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_70 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

analyze_block_71 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_72 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

analyze_block_73 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_74 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

analyze_block_75 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_76 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

analyze_block_77 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_78 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

analyze_block_79 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_80 <- function(d) {
  sum(d$x1 > 1) / nrow(d)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Print results for the first 10 blocks
for (i in 1:10) {
  print(paste("Block", i))
  print(get(paste0("analyze_block_", i)))(d)
}

# Print results for blocks 61-80
for (i in 61:80) {
  print(paste("Block", i))
  print(get(paste0("analyze_block_", i)))(d)
}
