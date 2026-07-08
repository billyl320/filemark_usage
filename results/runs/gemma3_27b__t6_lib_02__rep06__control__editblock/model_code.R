# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, sd = 0.5)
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
  hist(d$x1)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  hist(d$x2)
}

analyze_block_9 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  sd(d$x3)
}

analyze_block_13 <- function(d) {
  hist(d$x3)
}

analyze_block_14 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  summary(d$y)
}

analyze_block_17 <- function(d) {
  sd(d$y)
}

analyze_block_18 <- function(d) {
  hist(d$y)
}

analyze_block_19 <- function(d) {
  table(d$g)
}

analyze_block_20 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_21 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_22 <- function(d) {
  mean(d$x1[d$g == "B"])
}

analyze_block_23 <- function(d) {
  mean(d$x1[d$g == "C"])
}

analyze_block_24 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_25 <- function(d) {
  mean(d$x2[d$g == "B"])
}

analyze_block_26 <- function(d) {
  mean(d$x2[d$g == "C"])
}

analyze_block_27 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_28 <- function(d) {
  mean(d$x3[d$g == "B"])
}

analyze_block_29 <- function(d) {
  mean(d$x3[d$g == "C"])
}

analyze_block_30 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_31 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_32 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_33 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))$coefficients
}

analyze_block_37 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))$coefficients
}

analyze_block_38 <- function(d) {
  plot(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_39 <- function(d) {
  plot(lm(y ~ x1 + x2, data = d))
}

analyze_block_40 <- function(d) {
  plot(lm(y ~ x1 + x3, data = d))
}

analyze_block_41 <- function(d) {
  plot(lm(y ~ x2 + x3, data = d))
}

analyze_block_42 <- function(d) {
  length(d$x1[d$x1 > 1])
}

analyze_block_43 <- function(d) {
  length(d$x2[d$x2 > 1])
}

analyze_block_44 <- function(d) {
  length(d$x3[d$x3 > 1])
}

analyze_block_45 <- function(d) {
  length(d$y[d$y > 1])
}

analyze_block_46 <- function(d) {
  length(d$x1[d$x1 < -1])
}

analyze_block_47 <- function(d) {
  length(d$x2[d$x2 < -1])
}

analyze_block_48 <- function(d) {
  length(d$x3[d$x3 < -1])
}

analyze_block_49 <- function(d) {
  length(d$y[d$y < -1])
}

analyze_block_50 <- function(d) {
  length(d$x1[d$x1 > 0])
}

analyze_block_51 <- function(d) {
  length(d$x2[d$x2 > 0])
}

analyze_block_52 <- function(d) {
  length(d$x3[d$x3 > 0])
}

analyze_block_53 <- function(d) {
  length(d$y[d$y > 0])
}

analyze_block_54 <- function(d) {
  length(d$x1[d$x1 < 0])
}

analyze_block_55 <- function(d) {
  length(d$x2[d$x2 < 0])
}

analyze_block_56 <- function(d) {
  length(d$x3[d$x3 < 0])
}

analyze_block_57 <- function(d) {
  length(d$y[d$y < 0])
}

analyze_block_58 <- function(d) {
  length(d$x1[d$x1 > 1])
}

analyze_block_59 <- function(d) {
  length(d$x2[d$x2 > 1])
}

analyze_block_60 <- function(d) {
  length(d$x3[d$x3 > 1])
}

analyze_block_61 <- function(d) {
  length(d$y[d$y > 1])
}

analyze_block_62 <- function(d) {
  length(d$x1[d$x1 < -1])
}

analyze_block_63 <- function(d) {
  length(d$x2[d$x2 < -1])
}

analyze_block_64 <- function(d) {
  length(d$x3[d$x3 < -1])
}

analyze_block_65 <- function(d) {
  length(d$y[d$y < -1])
}

analyze_block_66 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_67 <- function(d) {
  aggregate(x1 ~ g, data = d, mean)
}

analyze_block_68 <- function(d) {
  aggregate(x2 ~ g, data = d, mean)
}

analyze_block_69 <- function(d) {
  aggregate(x3 ~ g, data = d, mean)
}

analyze_block_70 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g, data = d)
}

analyze_block_71 <- function(d) {
  mean(d$x1)
}

analyze_block_72 <- function(d) {
  mean(d$x2)
}

analyze_block_73 <- function(d) {
  mean(d$x3)
}

analyze_block_74 <- function(d) {
  mean(d$y)
}

analyze_block_75 <- function(d) {
  sd(d$x1)
}

analyze_block_76 <- function(d) {
  sd(d$x2)
}

analyze_block_77 <- function(d) {
  sd(d$x3)
}

analyze_block_78 <- function(d) {
  sd(d$y)
}

analyze_block_79 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_80 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_81 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_82 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_83 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_84 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_85 <- function(d) {
  # Calculate the mean of y for each group
  mean_y_by_group <- aggregate(y ~ g, data = d, FUN = mean)
  
  # Print the result
  print(mean_y_by_group)
}

analyze_block_86 <- function(d) {
  # Calculate the mean of x1 for each group
  mean_x1_by_group <- aggregate(x1 ~ g, data = d, FUN = mean)
  
  # Print the result
  print(mean_x1_by_group)
}

analyze_block_87 <- function(d) {
  # Calculate the mean of x2 for each group
  mean_x2_by_group <- aggregate(x2 ~ g, data = d, FUN = mean)
  
  # Print the result
  print(mean_x2_by_group)
}

analyze_block_88 <- function(d) {
  # Calculate the mean of x3 for each group
  mean_x3_by_group <- aggregate(x3 ~ g, data = d, FUN = mean)
  
  # Print the result
  print(mean_x3_by_group)
}

analyze_block_89 <- function(d) {
  # Fit a linear model with y as the dependent variable and x1, x2, x3, and g as predictors
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  
  # Print the summary of the model
  print(summary(model))
}

analyze_block_90 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply all the analysis functions
results <- list()
for (i in 1:90) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}
