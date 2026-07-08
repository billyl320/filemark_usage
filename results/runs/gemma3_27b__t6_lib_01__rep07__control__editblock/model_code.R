# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

analyze_block_1 <- function(d) { list(summary(d)) }
analyze_block_2 <- function(d) { list(sd(d$x1)) }
analyze_block_3 <- function(d) { list(mean(d$x2)) }
analyze_block_4 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_5 <- function(d) { list(table(d$g)) }
analyze_block_6 <- function(d) { list(summary(d$x3)) }
analyze_block_7 <- function(d) { list(nrow(d)) }
analyze_block_8 <- function(d) { list(range(d$y)) }
analyze_block_9 <- function(d) { list(quantile(d$x1)) }
analyze_block_10 <- function(d) { list(hist(d$x2)) }
analyze_block_11 <- function(d) { list(boxplot(d$y ~ d$g)) }
analyze_block_12 <- function(d) { list(plot(d$x1, d$y)) }
analyze_block_13 <- function(d) { list(lm(y ~ x1, data = d)) }
analyze_block_14 <- function(d) { list(sd(d$x2)) }
analyze_block_15 <- function(d) { list(mean(d$x1)) }
analyze_block_16 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_17 <- function(d) { list(table(d$g)) }
analyze_block_18 <- function(d) { list(summary(d$x3)) }
analyze_block_19 <- function(d) { list(nrow(d)) }
analyze_block_20 <- function(d) { list(range(d$y)) }
analyze_block_21 <- function(d) { list(quantile(d$x2)) }
analyze_block_22 <- function(d) { list(hist(d$x1)) }
analyze_block_23 <- function(d) { list(boxplot(d$y ~ d$g)) }
analyze_block_24 <- function(d) { list(plot(d$x2, d$y)) }
analyze_block_25 <- function(d) { list(lm(y ~ x2, data = d)) }
analyze_block_26 <- function(d) { list(sd(d$x3)) }
analyze_block_27 <- function(d) { list(mean(d$x1)) }
analyze_block_28 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_29 <- function(d) { list(table(d$g)) }
analyze_block_30 <- function(d) { list(summary(d$x3)) }
analyze_block_31 <- function(d) { list(nrow(d)) }
analyze_block_32 <- function(d) { list(range(d$y)) }
analyze_block_33 <- function(d) { list(quantile(d$x1)) }
analyze_block_34 <- function(d) { list(hist(d$x2)) }
analyze_block_35 <- function(d) { list(boxplot(d$y ~ d$g)) }
analyze_block_36 <- function(d) { list(plot(d$x1, d$y)) }
analyze_block_37 <- function(d) { list(lm(y ~ x1, data = d)) }
analyze_block_38 <- function(d) { list(sd(d$x2)) }
analyze_block_39 <- function(d) { list(mean(d$x1)) }
analyze_block_40 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_41 <- function(d) { list(table(d$g)) }
analyze_block_42 <- function(d) { list(summary(d$x3)) }
analyze_block_43 <- function(d) { list(nrow(d)) }
analyze_block_44 <- function(d) { list(range(d$y)) }
analyze_block_45 <- function(d) { list(quantile(d$x1)) }
analyze_block_46 <- function(d) { list(hist(d$x2)) }
analyze_block_47 <- function(d) { list(boxplot(d$y ~ d$g)) }
analyze_block_48 <- function(d) { list(plot(d$x2, d$y)) }
analyze_block_49 <- function(d) { list(lm(y ~ x2, data = d)) }
analyze_block_50 <- function(d) { list(sd(d$x3)) }
analyze_block_51 <- function(d) { list(mean(d$x1)) }
analyze_block_52 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_53 <- function(d) { list(table(d$g)) }
analyze_block_54 <- function(d) { list(summary(d$x3)) }
analyze_block_55 <- function(d) { list(nrow(d)) }
analyze_block_56 <- function(d) { list(range(d$y)) }
analyze_block_57 <- function(d) { list(quantile(d$x1)) }
analyze_block_58 <- function(d) { list(hist(d$x2)) }
analyze_block_59 <- function(d) { list(boxplot(d$y ~ d$g)) }
analyze_block_60 <- function(d) { list(plot(d$x1, d$y)) }
analyze_block_61 <- function(d) { list(lm(y ~ x1, data = d)) }
analyze_block_62 <- function(d) { list(sd(d$x2)) }
analyze_block_63 <- function(d) { list(mean(d$x1)) }
analyze_block_64 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_65 <- function(d) { list(table(d$g)) }
analyze_block_66 <- function(d) { list(summary(d$x3)) }
analyze_block_67 <- function(d) { list(nrow(d)) }
analyze_block_68 <- function(d) {
  # Calculate group means of y by g
  group_means <- tapply(d$y, d$g, mean)
  list(group_means)
}
analyze_block_69 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_standardized <- d$x1 / sd(d$x1)
  list(sd(d$x1_standardized)) #sd should be 1
}
analyze_block_70 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}
analyze_block_71 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  list(lm(y ~ x1 + x2, data = d))
}
analyze_block_72 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  list(mean(d$x3, na.rm = TRUE))
}
analyze_block_73 <- function(d) {
  # Calculate group means of y by g
  group_means <- tapply(d$y, d$g, mean)
  list(group_means)
}
analyze_block_74 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_standardized <- d$x1 / sd(d$x1)
  list(sd(d$x1_standardized)) #sd should be 1
}
analyze_block_75 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}
analyze_block_76 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  list(lm(y ~ x1 + x2, data = d))
}
analyze_block_77 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  list(mean(d$x3, na.rm = TRUE))
}
analyze_block_78 <- function(d) {
  # Calculate group means of y by g
  group_means <- tapply(d$y, d$g, mean)
  list(group_means)
}
analyze_block_79 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_standardized <- d$x1 / sd(d$x1)
  list(sd(d$x1_standardized)) #sd should be 1
}
analyze_block_80 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}
analyze_block_81 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  list(lm(y ~ x1 + x2, data = d))
}
analyze_block_82 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  list(mean(d$x3, na.rm = TRUE))
}

# ---- main ----
data <- make_data()

# Run all analyses
results <- lapply(1:82, function(i) {
  get(paste0("analyze_block_", i))(data)
})

# Print the results (optional)
print(results)
