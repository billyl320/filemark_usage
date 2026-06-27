# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 - 1*x3 + ifelse(g == "A", 5, ifelse(g == "B", 2, 0)) + rnorm(n, 0, 2)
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
  mean(d$y[d$g == "A"])
}

analyze_block_6 <- function(d) {
  mean(d$y[d$g == "B"])
}

analyze_block_7 <- function(d) {
  mean(d$y[d$g == "C"])
}

analyze_block_8 <- function(d) {
  sd(d$x1)
}

analyze_block_9 <- function(d) {
  sd(d$x2)
}

analyze_block_10 <- function(d) {
  sd(d$x3)
}

analyze_block_11 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_12 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_13 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_14 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_15 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_17 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_18 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_19 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x1 + g, data = d))
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x2 + g, data = d))
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x3 + g, data = d))
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x1 * g, data = d))
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x2 * g, data = d))
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x3 * g, data = d))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + x2 * g, data = d))
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x1 + x3 * g, data = d))
}

analyze_block_29 <- function(d) {
  summary(lm(y ~ x2 + x3 * g, data = d))
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 * x3, data = d))
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x2 * x3, data = d))
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d))
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1*x3, data = d))
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x2*x3, data = d))
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1*x2*x3, data = d))
}

analyze_block_37 <- function(d) {
  summary(lm(y ~ x1 + g + x1*g, data = d))
}

analyze_block_38 <- function(d) {
  summary(lm(y ~ x2 + g + x2*g, data = d))
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ x3 + g + x3*g, data = d))
}

analyze_block_40 <- function(d) {
  summary(lm(y ~ x1 + x2 + g + x1*g + x2*g, data = d))
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x1 + x3 + g + x1*g + x3*g, data = d))
}

analyze_block_42 <- function(d) {
  summary(lm(y ~ x2 + x3 + g + x2*g + x3*g, data = d))
}

analyze_block_43 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + g + x1*g + x2*g + x3*g, data = d))
}

analyze_block_44 <- function(d) {
  mean(d$y[d$g == "A"])
}

analyze_block_45 <- function(d) {
  mean(d$y[d$g == "B"])
}

analyze_block_46 <- function(d) {
  mean(d$y[d$g == "C"])
}

analyze_block_47 <- function(d) {
  sd(d$x1)
}

analyze_block_48 <- function(d) {
  sd(d$x2)
}

analyze_block_49 <- function(d) {
  sd(d$x3)
}

analyze_block_50 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_51 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_52 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_56 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_57 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_58 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_59 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_60 <- function(d) {
  summary(lm(y ~ x1 + g, data = d))
}

analyze_block_61 <- function(d) {
  summary(lm(y ~ x2 + g, data = d))
}

analyze_block_62 <- function(d) {
  summary(lm(y ~ x3 + g, data = d))
}

analyze_block_63 <- function(d) {
  summary(lm(y ~ x1 * g, data = d))
}

analyze_block_64 <- function(d) {
  summary(lm(y ~ x2 * g, data = d))
}

analyze_block_65 <- function(d) {
  summary(lm(y ~ x3 * g, data = d))
}

analyze_block_66 <- function(d) {
  summary(lm(y ~ x1 + x2 * g, data = d))
}

analyze_block_67 <- function(d) {
  summary(lm(y ~ x1 + x3 * g, data = d))
}

analyze_block_68 <- function(d) {
  summary(lm(y ~ x2 + x3 * g, data = d))
}

analyze_block_69 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d))
}

analyze_block_70 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1*x3, data = d))
}

analyze_block_71 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x2*x3, data = d))
}

analyze_block_72 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1*x2*x3, data = d))
}

analyze_block_73 <- function(d) {
  summary(lm(y ~ x1 + g + x1*g, data = d))
}

analyze_block_74 <- function(d) {
  summary(lm(y ~ x2 + g + x2*g, data = d))
}

analyze_block_75 <- function(d) {
  summary(lm(y ~ x3 + g + x3*g, data = d))
}

analyze_block_76 <- function(d) {
  summary(lm(y ~ x1 + x2 + g + x1*g + x2*g, data = d))
}

analyze_block_77 <- function(d) {
  summary(lm(y ~ x1 + x3 + g + x1*g + x3*g, data = d))
}

analyze_block_78 <- function(d) {
  summary(lm(y ~ x2 + x3 + g + x2*g + x3*g, data = d))
}

analyze_block_79 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + g + x1*g + x2*g + x3*g, data = d))
}

analyze_block_80 <- function(d) {
  mean(d$y[d$g == "A"])
}

analyze_block_81 <- function(d) {
  mean(d$y[d$g == "B"])
}

analyze_block_82 <- function(d) {
  mean(d$y[d$g == "C"])
}

analyze_block_83 <- function(d) {
  sd(d$x1)
}

analyze_block_84 <- function(d) {
  sd(d$x2)
}

analyze_block_85 <- function(d) {
  sd(d$x3)
}

analyze_block_86 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_87 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_88 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_89 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_90 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_91 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_92 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_93 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_94 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_95 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_96 <- function(d) {
  summary(lm(y ~ x1 + g, data = d))
}

analyze_block_97 <- function(d) {
  summary(lm(y ~ x2 + g, data = d))
}

analyze_block_98 <- function(d) {
  summary(lm(y ~ x3 + g, data = d))
}

analyze_block_99 <- function(d) {
  summary(lm(y ~ x1 * g, data = d))
}

analyze_block_100 <- function(d) {
  summary(lm(y ~ x2 * g, data = d))
}

# ---- main ----
d <- make_data()

# Calculate the number of observations greater than 1
count_greater_than_one <- sum(d$y > 1)

# Calculate the number of observations less than -1
count_less_than_negative_one <- sum(d$y < -1)

# Calculate the mean of x1
mean_x1 <- mean(d$x1)

# Calculate the standard deviation of x2
sd_x2 <- sd(d$x2)

# Calculate the correlation between x1 and x2
correlation_x1_x2 <- cor(d$x1, d$x2)

# Print the results
cat("Number of observations greater than 1:", count_greater_than_one, "\n")
cat("Number of observations less than -1:", count_less_than_negative_one, "\n")
cat("Mean of x1:", mean_x1, "\n")
cat("Standard deviation of x2:", sd_x2, "\n")
cat("Correlation between x1 and x2:", correlation_x1_x2, "\n")

# Run all analysis blocks
for (i in 1:100) {
  cat("Block", i, "\n")
  print(get(paste0("analyze_block_", i)))(d)
  cat("\n")
}
