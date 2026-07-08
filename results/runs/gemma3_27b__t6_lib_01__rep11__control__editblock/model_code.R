# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- sample(c(1, 2, 3, NA), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n, 0, 1)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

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
  sum(is.na(d$x3))
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  table(d$g)
}

analyze_block_7 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_8 <- function(d) {
  hist(d$x1)
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  nrow(d)
}

analyze_block_11 <- function(d) {
  mean(d$x1)
}

analyze_block_12 <- function(d) {
  sd(d$y)
}

analyze_block_13 <- function(d) {
  min(d$x2)
}

analyze_block_14 <- function(d) {
  max(d$x3, na.rm = TRUE)
}

analyze_block_15 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_16 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_17 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_18 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  sd(d$x1)
}

analyze_block_19 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mean(d$x3, na.rm = TRUE)
}

analyze_block_20 <- function(d) {
  quantile(d$x1)
}

analyze_block_21 <- function(d) {
  quantile(d$y)
}

analyze_block_22 <- function(d) {
  range(d$x2)
}

analyze_block_23 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_24 <- function(d) {
  median(d$x1)
}

analyze_block_25 <- function(d) {
  median(d$y)
}

analyze_block_26 <- function(d) {
  var(d$x2)
}

analyze_block_27 <- function(d) {
  var(d$x3, na.rm = TRUE)
}

analyze_block_28 <- function(d) {
  length(unique(d$g))
}

analyze_block_29 <- function(d) {
  table(d$g)
}

analyze_block_30 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_31 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_32 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_33 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_34 <- function(d) {
  cor(d$x1, d$x3, use = "complete.obs")
}

analyze_block_35 <- function(d) {
  cor(d$x2, d$x3, use = "complete.obs")
}

analyze_block_36 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_37 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_38 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_40 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_42 <- function(d) {
  plot(lm(y ~ x1, data = d))
}

analyze_block_43 <- function(d) {
  plot(lm(y ~ x2, data = d))
}

analyze_block_44 <- function(d) {
  plot(lm(y ~ x1 + x2, data = d))
}

analyze_block_45 <- function(d) {
  hist(d$x1, main = "Histogram of x1")
}

analyze_block_46 <- function(d) {
  hist(d$x2, main = "Histogram of x2")
}

analyze_block_47 <- function(d) {
  hist(d$x3, main = "Histogram of x3", breaks = 3)
}

analyze_block_48 <- function(d) {
  boxplot(d$x1, main = "Boxplot of x1")
}

analyze_block_49 <- function(d) {
  boxplot(d$x2, main = "Boxplot of x2")
}

analyze_block_50 <- function(d) {
  boxplot(d$x3, main = "Boxplot of x3")
}

analyze_block_51 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of x1 vs y")
}

analyze_block_52 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of x2 vs y")
}

analyze_block_53 <- function(d) {
  plot(d$x3, d$y, main = "Scatterplot of x3 vs y")
}

analyze_block_54 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_55 <- function(d) {
  aggregate(y ~ g, data = d, median)
}

analyze_block_56 <- function(d) {
  aggregate(x1 ~ g, data = d, mean)
}

analyze_block_57 <- function(d) {
  aggregate(x2 ~ g, data = d, mean)
}

analyze_block_58 <- function(d) {
  aggregate(x3 ~ g, data = d, mean, na.rm = TRUE)
}

analyze_block_59 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = g, y = y)) + geom_boxplot()
}

analyze_block_60 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point()
}

analyze_block_61 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y)) + geom_point()
}

analyze_block_62 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y)) + geom_point()
}

analyze_block_63 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y, color = g)) + geom_point()
}

analyze_block_64 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y, color = g)) + geom_point()
}

analyze_block_65 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y, color = g)) + geom_point()
}

analyze_block_66 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_67 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_68 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_69 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1).
  sd(d$x1)
}

analyze_block_70 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mean(d$x3, na.rm = TRUE)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Call all analysis functions
results <- list()
for (i in 1:70) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:70) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
# }
