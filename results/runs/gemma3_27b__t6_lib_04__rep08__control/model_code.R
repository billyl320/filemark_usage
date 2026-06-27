# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3)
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
  cor(d$x3, d$y)
}

analyze_block_6 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_7 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_13 <- function(d) {
  hist(d$x1, main = "Histogram of x1")
}

analyze_block_14 <- function(d) {
  hist(d$x2, main = "Histogram of x2")
}

analyze_block_15 <- function(d) {
  hist(d$x3, main = "Histogram of x3")
}

analyze_block_16 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of x1 vs y")
}

analyze_block_17 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of x2 vs y")
}

analyze_block_18 <- function(d) {
  plot(d$x3, d$y, main = "Scatterplot of x3 vs y")
}

analyze_block_19 <- function(d) {
  boxplot(y ~ x3, data = d, main = "Boxplot of y by x3")
}

analyze_block_20 <- function(d) {
  mean(d$y[d$x3 == 1]) - mean(d$y[d$x3 == 0])
}

analyze_block_21 <- function(d) {
  sd(d$x1)
}

analyze_block_22 <- function(d) {
  sd(d$x2)
}

analyze_block_23 <- function(d) {
  sd(d$x3)
}

analyze_block_24 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_25 <- function(d) {
  table(d$x3)
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 * x3, data = d))
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x2 * x3, data = d))
}

analyze_block_29 <- function(d) {
  summary(lm(y ~ x1 + x2 + x1*x2, data = d))
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1 + x3 + x1*x3, data = d))
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x2 + x3 + x2*x3, data = d))
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d))
}

analyze_block_33 <- function(d) {
  plot(d$x1, d$x2, main = "Scatterplot of x1 vs x2")
}

analyze_block_34 <- function(d) {
  plot(d$x1, d$x3, main = "Scatterplot of x1 vs x3")
}

analyze_block_35 <- function(d) {
  plot(d$x2, d$x3, main = "Scatterplot of x2 vs x3")
}

analyze_block_36 <- function(d) {
  d$x1_sq <- d$x1^2
  summary(lm(y ~ x1_sq, data = d))
}

analyze_block_37 <- function(d) {
  d$x2_sq <- d$x2^2
  summary(lm(y ~ x2_sq, data = d))
}

analyze_block_38 <- function(d) {
  d$x3_sq <- d$x3^2
  summary(lm(y ~ x3_sq, data = d))
}

analyze_block_39 <- function(d) {
  d$x1_cubed <- d$x1^3
  summary(lm(y ~ x1_cubed, data = d))
}

analyze_block_40 <- function(d) {
  d$x2_cubed <- d$x2^3
  summary(lm(y ~ x2_cubed, data = d))
}

analyze_block_41 <- function(d) {
  d$x3_cubed <- d$x3^3
  summary(lm(y ~ x3_cubed, data = d))
}

analyze_block_42 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  summary(lm(y ~ x1_x2, data = d))
}

analyze_block_43 <- function(d) {
  d$x1_x3 <- d$x1 * d$x3
  summary(lm(y ~ x1_x3, data = d))
}

analyze_block_44 <- function(d) {
  d$x2_x3 <- d$x2 * d$x3
  summary(lm(y ~ x2_x3, data = d))
}

analyze_block_45 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x3, mean)
}

analyze_block_46 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_47 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_48 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_49 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_50 <- function(d) {
  summary(lm(y ~ x1_std + x2, data = d))
}

analyze_block_51 <- function(d) {
  summary(lm(y ~ x1_std + x3, data = d))
}

analyze_block_52 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1_std + x2 + x3, data = d))
}

analyze_block_54 <- function(d) {
  hist(d$x1_std, main = "Histogram of Standardized x1")
}

analyze_block_55 <- function(d) {
  plot(d$x1_std, d$y, main = "Scatterplot of Standardized x1 vs y")
}

analyze_block_56 <- function(d) {
  boxplot(y ~ x3, data = d, main = "Boxplot of y by x3")
}

analyze_block_57 <- function(d) {
  mean(d$y[d$x3 == 1]) - mean(d$y[d$x3 == 0])
}

analyze_block_58 <- function(d) {
  cor(d$x1_std, d$y)
}

analyze_block_59 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_60 <- function(d) {
  cor(d$x3, d$y)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run all the analyses
results <- list()
for (i in 1:60) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:60) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
#   print("---")
# }
