# ---- data generation ----

make_data <- function(n = 500) {
  set.seed(42)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 3 + 2 * x1 - 1.5 * x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  x3 <- rnorm(n) * (g == "A") + rnorm(n, mean = 2) * (g == "B") + rnorm(n, mean = -2) * (g == "C")
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  # Group-wise summary statistics
  summary_stats <- aggregate(cbind(y, x1, x2, x3) ~ g, data = d, mean)
  colnames(summary_stats)[5] <- "mean_y"
  colnames(summary_stats)[6] <- "mean_x1"
  colnames(summary_stats)[7] <- "mean_x2"
  colnames(summary_stats)[8] <- "mean_x3"
  summary_stats
}

analyze_block_2 <- function(d) {
  # Correlation matrix of x1, x2, and y
  cor_matrix <- cor(d[, c("x1", "x2", "y")])
  list(correlation_matrix = cor_matrix)
}

analyze_block_3 <- function(d) {
  # Linear model with interaction between x1 and x2
  lm_model <- lm(y ~ x1 * x2, data = d)
  summary(lm_model)
}

analyze_block_4 <- function(d) {
  # Group-wise linear models for y ~ x1 + x2
  group_models <- lapply(split(d, d$g), function(df) {
    lm(y ~ x1 + x2, data = df)
  })
  list(group_models = group_models)
}

analyze_block_5 <- function(d) {
  # Standardize x1 and compute mean of x3 with na.rm = TRUE
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(z_x1 = z_x1, mean_x3 = mean_x3)
}

analyze_block_6 <- function(d) {
  # Linear model with standardized x1
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  lm_model <- lm(y ~ z_x1 + x2, data = d)
  summary(lm_model)
}

analyze_block_7 <- function(d) {
  # Group-wise standardization of x1 and computation of mean of x3 with na.rm = TRUE
  group_stats <- lapply(split(d, d$g), function(df) {
    z_x1 <- (df$x1 - mean(df$x1)) / sd(df$x1)
    mean_x3 <- mean(df$x3, na.rm = TRUE)
    list(z_x1 = z_x1, mean_x3 = mean_x3)
  })
  list(group_stats = group_stats)
}

analyze_block_8 <- function(d) {
  # Group-wise linear models with standardized x1
  group_models <- lapply(split(d, d$g), function(df) {
    z_x1 <- (df$x1 - mean(df$x1)) / sd(df$x1)
    lm(y ~ z_x1 + x2, data = df)
  })
  list(group_models = group_models)
}

analyze_block_9 <- function(d) {
  # Summary statistics of standardized x1 and mean of x3 with na.rm = TRUE
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  summary_stats <- data.frame(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1), mean_x3 = mean_x3)
  summary_stats
}

analyze_block_10 <- function(d) {
  # Group-wise summary statistics of standardized x1 and mean of x3 with na.rm = TRUE
  group_stats <- lapply(split(d, d$g), function(df) {
    z_x1 <- (df$x1 - mean(df$x1)) / sd(df$x1)
    mean_x3 <- mean(df$x3, na.rm = TRUE)
    data.frame(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1), mean_x3 = mean_x3)
  })
  list(group_stats = group_stats)
}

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

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
