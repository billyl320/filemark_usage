# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2 + 1.5*x1 - 0.8*x2 + 0.5*x3 + ifelse(g == "B", 2, 0) + rnorm(n)
  data.frame(x1, x2, x3, g, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  table(d$g)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_7 <- function(d) {
  mean(d$y)
}

analyze_block_8 <- function(d) {
  sd(d$y)
}

analyze_block_9 <- function(d) {
  summary(d$y)
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)$coefficients
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_17 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_18 <- function(d) {
  tapply(d$y, d$g, sd)
}

analyze_block_19 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x1 * g, data = d)
  summary(model)$coefficients
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x2 * g, data = d)
  summary(model)$coefficients
}

analyze_block_22 <- function(d) {
  model <- lm(y ~ x3 * g, data = d)
  summary(model)$coefficients
}

analyze_block_23 <- function(d) {
  model <- lm(y ~ x1 + x2 + g, data = d)
  summary(model)$coefficients
}

analyze_block_24 <- function(d) {
  model <- lm(y ~ x1 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_25 <- function(d) {
  model <- lm(y ~ x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_26 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_27 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_28 <- function(d) {
  mean(d$x1[d$g == "B"])
}

analyze_block_29 <- function(d) {
  mean(d$x1[d$g == "C"])
}

analyze_block_30 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_31 <- function(d) {
  mean(d$x2[d$g == "B"])
}

analyze_block_32 <- function(d) {
  mean(d$x2[d$g == "C"])
}

analyze_block_33 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_34 <- function(d) {
  mean(d$x3[d$g == "B"])
}

analyze_block_35 <- function(d) {
  mean(d$x3[d$g == "C"])
}

analyze_block_36 <- function(d) {
  sd(d$x1[d$g == "A"])
}

analyze_block_37 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_38 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_39 <- function(d) {
  sd(d$x2[d$g == "A"])
}

analyze_block_40 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_41 <- function(d) {
  sd(d$x2[d$g == "C"])
}

analyze_block_42 <- function(d) {
  sd(d$x3[d$g == "A"])
}

analyze_block_43 <- function(d) {
  sd(d$x3[d$g == "B"])
}

analyze_block_44 <- function(d) {
  sd(d$x3[d$g == "C"])
}

analyze_block_45 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_46 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  anova(model)
}

analyze_block_47 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)$coefficients
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 * x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_51 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_52 <- function(d) {
  model <- lm(y ~ x1 * g + x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_53 <- function(d) {
  model <- lm(y ~ x2 * g + x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_54 <- function(d) {
  model <- lm(y ~ x3 * g + x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_55 <- function(d) {
  model <- lm(y ~ x1 * g + x2 * g + x3, data = d)
  summary(model)$coefficients
}

analyze_block_56 <- function(d) {
  model <- lm(y ~ x1 * g + x2 * g + x3 * g, data = d)
  summary(model)$coefficients
}

analyze_block_57 <- function(d) {
  # Calculate the mean of y for each group
  tapply(d$y, d$g, mean)
}

analyze_block_58 <- function(d) {
  # Calculate the standard deviation of y for each group
  tapply(d$y, d$g, sd)
}

analyze_block_59 <- function(d) {
  # Create a boxplot of y for each group
  boxplot(y ~ g, data = d, main = "Boxplot of y by Group")
}

analyze_block_60 <- function(d) {
  # Fit a linear model with x1 and g as predictors
  model <- lm(y ~ x1 + g, data = d)
  summary(model)$coefficients
}

analyze_block_61 <- function(d) {
  # Fit a linear model with x2 and g as predictors
  model <- lm(y ~ x2 + g, data = d)
  summary(model)$coefficients
}

analyze_block_62 <- function(d) {
  # Fit a linear model with x3 and g as predictors
  model <- lm(y ~ x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_63 <- function(d) {
  # Fit a linear model with x1, x2, and g as predictors
  model <- lm(y ~ x1 + x2 + g, data = d)
  summary(model)$coefficients
}

analyze_block_64 <- function(d) {
  # Fit a linear model with x1, x3, and g as predictors
  model <- lm(y ~ x1 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_65 <- function(d) {
  # Fit a linear model with x2, x3, and g as predictors
  model <- lm(y ~ x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_66 <- function(d) {
  # Fit a linear model with x1, x2, x3, and g as predictors
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_67 <- function(d) {
  # Calculate the mean of x1 for each group
  tapply(d$x1, d$g, mean)
}

analyze_block_68 <- function(d) {
  # Calculate the mean of x2 for each group
  tapply(d$x2, d$g, mean)
}

analyze_block_69 <- function(d) {
  # Calculate the mean of x3 for each group
  tapply(d$x3, d$g, mean)
}

analyze_block_70 <- function(d) {
  # Calculate the standard deviation of x1 for each group
  tapply(d$x1, d$g, sd)
}

analyze_block_71 <- function(d) {
  # Calculate the standard deviation of x2 for each group
  tapply(d$x2, d$g, sd)
}

analyze_block_72 <- function(d) {
  # Calculate the standard deviation of x3 for each group
  tapply(d$x3, d$g, sd)
}

analyze_block_73 <- function(d) {
  # Fit a linear model with x1 and x2 as predictors
  model <- lm(y ~ x1 + x2, data = d)
  anova(model)
}

analyze_block_74 <- function(d) {
  # Fit a linear model with x1 and x3 as predictors
  model <- lm(y ~ x1 + x3, data = d)
  anova(model)
}

analyze_block_75 <- function(d) {
  # Fit a linear model with x2 and x3 as predictors
  model <- lm(y ~ x2 + x3, data = d)
  anova(model)
}

analyze_block_76 <- function(d) {
  # Fit a linear model with x1, x2, and x3 as predictors
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_77 <- function(d) {
  # Fit a linear model with x1, x2, x3, and g as predictors
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  anova(model)
}

analyze_block_78 <- function(d) {
  # Fit a linear model with x1 and x2 interaction
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)$coefficients
}

analyze_block_79 <- function(d) {
  # Fit a linear model with x1 and x3 interaction
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_80 <- function(d) {
  # Fit a linear model with x2 and x3 interaction
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_81 <- function(d) {
  # Fit a linear model with x1, x2, and x3 interaction
  model <- lm(y ~ x1 * x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_82 <- function(d) {
  # Fit a linear model with x1, x2, x3, and g
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_83 <- function(d) {
  # Fit a linear model with x1, g, and x2
  model <- lm(y ~ x1 + g + x2, data = d)
  summary(model)$coefficients
}

analyze_block_84 <- function(d) {
  # Fit a linear model with x1, g, and x3
  model <- lm(y ~ x1 + g + x3, data = d)
  summary(model)$coefficients
}

analyze_block_85 <- function(d) {
  # Fit a linear model with x2, g, and x3
  model <- lm(y ~ x2 + g + x3, data = d)
  summary(model)$coefficients
}

analyze_block_86 <- function(d) {
  # Fit a linear model with x1, x2, g, and x3
  model <- lm(y ~ x1 + x2 + g + x3, data = d)
  summary(model)$coefficients
}

analyze_block_87 <- function(d) {
  # Fit a linear model with x1, x2, x3, and g
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_88 <- function(d) {
  # Count the number of observations where x1 is greater than 1
  sum(d$x1 > 1)
}

analyze_block_89 <- function(d) {
  # Count the number of observations where x2 is less than -1
  sum(d$x2 < -1)
}

analyze_block_90 <- function(d) {
  # Count the number of observations where x3 is between 0 and 1
  sum(d$x3 >= 0 & d$x3 <= 1)
}

analyze_block_91 <- function(d) {
  # Calculate the proportion of observations where g is equal to A
  mean(d$g == "A")
}

analyze_block_92 <- function(d) {
  # Calculate the proportion of observations where g is equal to B
  mean(d$g == "B")
}

analyze_block_93 <- function(d) {
  # Calculate the proportion of observations where g is equal to C
  mean(d$g == "C")
}

analyze_block_94 <- function(d) {
  # Calculate the mean of y for observations where x1 is greater than 0
  mean(d$y[d$x1 > 0])
}

analyze_block_95 <- function(d) {
  # Calculate the mean of y for observations where x2 is less than 0
  mean(d$y[d$x2 < 0])
}

analyze_block_96 <- function(d) {
  # Calculate the mean of y for observations where x3 is greater than 0
  mean(d$y[d$x3 > 0])
}

analyze_block_97 <- function(d) {
  # Calculate the mean of y for observations where g is equal to A
  mean(d$y[d$g == "A"])
}

analyze_block_98 <- function(d) {
  # Calculate the mean of y for observations where g is equal to B
  mean(d$y[d$g == "B"])
}

analyze_block_99 <- function(d) {
  # Calculate the mean of y for observations where g is equal to C
  mean(d$y[d$g == "C"])
}

analyze_block_100 <- function(d) {
  # Calculate the median of y
  median(d$y)
}

# Create a data frame
set.seed(123)
data <- data.frame(
  x1 = rnorm(100),
  x2 = rnorm(100),
  x3 = rnorm(100),
  g = sample(c("A", "B", "C"), 100, replace = TRUE),
  y = 2*x1 + x2 - 0.5*x3 + rnorm(100)
)

# Run all the analysis functions
results <- lapply(1:100, function(i) {
  get(paste0("analyze_block_", i))(data)
})

# Print the results
print(results)
