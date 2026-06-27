# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  mean(d$x1)
}

analyze_block_4 <- function(d) {
  median(d$x1)
}

analyze_block_5 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_6 <- function(d) {
  quantile(d$x1, 0.75)
}

analyze_block_7 <- function(d) {
  range(d$x1)
}

analyze_block_8 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$g)
}

analyze_block_12 <- function(d) {
  table(d$g)
}

analyze_block_13 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_14 <- function(d) {
  mean(d$y[d$g == "A"])
}

analyze_block_15 <- function(d) {
  mean(d$y[d$g == "B"])
}

analyze_block_16 <- function(d) {
  mean(d$y[d$g == "C"])
}

analyze_block_17 <- function(d) {
  sd(d$y)
}

analyze_block_18 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_19 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_20 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_21 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_22 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_24 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_25 <- function(d) {
  sd(d$x2)
}

analyze_block_26 <- function(d) {
  mean(d$x2)
}

analyze_block_27 <- function(d) {
  median(d$x2)
}

analyze_block_28 <- function(d) {
  quantile(d$x2, 0.25)
}

analyze_block_29 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_30 <- function(d) {
  range(d$x2)
}

analyze_block_31 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_32 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_33 <- function(d) {
  plot(d$x3, d$x2)
}

analyze_block_34 <- function(d) {
  cor(d$x3, d$x2)
}

analyze_block_35 <- function(d) {
  boxplot(x2 ~ g, data = d)
}

analyze_block_36 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_37 <- function(d) {
  mean(d$x2[d$g == "B"])
}

analyze_block_38 <- function(d) {
  mean(d$x2[d$g == "C"])
}

analyze_block_39 <- function(d) {
  sd(d$x3)
}

analyze_block_40 <- function(d) {
  mean(d$x3)
}

analyze_block_41 <- function(d) {
  median(d$x3)
}

analyze_block_42 <- function(d) {
  quantile(d$x3, 0.25)
}

analyze_block_43 <- function(d) {
  quantile(d$x3, 0.75)
}

analyze_block_44 <- function(d) {
  range(d$x3)
}

analyze_block_45 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_46 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_47 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_48 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_49 <- function(d) {
  boxplot(x3 ~ g, data = d)
}

analyze_block_50 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_51 <- function(d) {
  mean(d$x3[d$g == "B"])
}

analyze_block_52 <- function(d) {
  mean(d$x3[d$g == "C"])
}

analyze_block_53 <- function(d) {
  # Compute group means of y by g (mean)
  aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_54 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_55 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

analyze_block_56 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_57 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be 1
}

analyze_block_58 <- function(d) {
  # Compute group means of y by g (mean)
  aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_59 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_60 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

analyze_block_61 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_62 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be 1
}

analyze_block_63 <- function(d) {
  # Compute group means of y by g (mean)
  aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_64 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_65 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

analyze_block_66 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_67 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be 1
}

analyze_block_68 <- function(d) {
  # Compute group means of y by g (mean)
  aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_69 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_70 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

# ---- main ----
d <- make_data()

# Run all analysis blocks
for (i in 1:70) {
  cat("Running block", i, "\n")
  result <- get(paste0("analyze_block_", i))(d)
  print(result)
  cat("\n")
}
