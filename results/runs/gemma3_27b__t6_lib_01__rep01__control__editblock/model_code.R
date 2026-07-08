# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 1)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) { list(summary(d$x1)) }
analyze_block_2 <- function(d) { list(summary(d$x2)) }
analyze_block_3 <- function(d) { list(summary(d$x3)) }
analyze_block_4 <- function(d) { list(summary(d$y)) }
analyze_block_5 <- function(d) { list(summary(d$g)) }
analyze_block_6 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_7 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_8 <- function(d) { list(cor(d$x3, d$y)) }
analyze_block_9 <- function(d) { list(table(d$g)) }
analyze_block_10 <- function(d) { list(mean(d$x1)) }
analyze_block_11 <- function(d) { list(mean(d$x2)) }
analyze_block_12 <- function(d) { list(mean(d$x3, na.rm = TRUE)) }
analyze_block_13 <- function(d) { list(mean(d$y)) }
analyze_block_14 <- function(d) { list(sd(d$x1)) }
analyze_block_15 <- function(d) { list(sd(d$x2)) }
analyze_block_16 <- function(d) { list(sd(d$x3, na.rm = TRUE)) }
analyze_block_17 <- function(d) { list(sd(d$y)) }
analyze_block_18 <- function(d) { list(quantile(d$x1)) }
analyze_block_19 <- function(d) { list(quantile(d$x2)) }
analyze_block_20 <- function(d) { list(quantile(d$x3, na.rm = TRUE)) }
analyze_block_21 <- function(d) { list(quantile(d$y)) }
analyze_block_22 <- function(d) { list(hist(d$x1)) }
analyze_block_23 <- function(d) { list(hist(d$x2)) }
analyze_block_24 <- function(d) { list(hist(d$x3, na.rm = TRUE)) }
analyze_block_25 <- function(d) { list(hist(d$y)) }
analyze_block_26 <- function(d) { list(plot(d$x1, d$y)) }
analyze_block_27 <- function(d) { list(plot(d$x2, d$y)) }
analyze_block_28 <- function(d) { list(plot(d$x3, d$y)) }
analyze_block_29 <- function(d) { list(boxplot(d$y ~ d$g)) }
analyze_block_30 <- function(d) { list(lm(y ~ x1, data = d)) }
analyze_block_31 <- function(d) { list(lm(y ~ x2, data = d)) }
analyze_block_32 <- function(d) { list(lm(y ~ x3, data = d)) }
analyze_block_33 <- function(d) { list(lm(y ~ x1 + x2, data = d)) }
analyze_block_34 <- function(d) { list(lm(y ~ x1 + x3, data = d)) }
analyze_block_35 <- function(d) { list(lm(y ~ x2 + x3, data = d)) }
analyze_block_36 <- function(d) { list(lm(y ~ x1 + x2 + x3, data = d)) }
analyze_block_37 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g, data = d))
}
analyze_block_38 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x1, data = d))
}
analyze_block_39 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x2, data = d))
}
analyze_block_40 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x3, data = d))
}
analyze_block_41 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x1 + x2, data = d))
}
analyze_block_42 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x1 + x3, data = d))
}
analyze_block_43 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x2 + x3, data = d))
}
analyze_block_44 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x1 + x2 + x3, data = d))
}
analyze_block_45 <- function(d) { list(aggregate(y ~ g, data = d, FUN = mean)) }
analyze_block_46 <- function(d) { list(aggregate(x1 ~ g, data = d, FUN = mean)) }
analyze_block_47 <- function(d) { list(aggregate(x2 ~ g, data = d, FUN = mean)) }
analyze_block_48 <- function(d) { list(aggregate(x3 ~ g, data = d, FUN = mean)) }
analyze_block_49 <- function(d) {
  count_greater_than_one <- sum(d$x1 > 1)
  list(count_greater_than_one)
}
analyze_block_50 <- function(d) {
  # Compute group means of y by g
  group_means <- aggregate(y ~ g, data = d, FUN = mean)
  list(group_means)
}
analyze_block_51 <- function(d) {
  # Include x2 in the linear model
  model <- lm(y ~ x1 + x2, data = d)
  list(summary(model))
}
analyze_block_52 <- function(d) {
  # Standardize x1
  d$x1_standardized <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sd(d$x1_standardized)) # Should be approximately 1
}
analyze_block_53 <- function(d) { list(summary(d$x1)) }
analyze_block_54 <- function(d) { list(summary(d$x2)) }
analyze_block_55 <- function(d) { list(summary(d$x3)) }
analyze_block_56 <- function(d) { list(summary(d$y)) }
analyze_block_57 <- function(d) { list(summary(d$g)) }
analyze_block_58 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_59 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_60 <- function(d) { list(cor(d$x3, d$y)) }
analyze_block_61 <- function(d) { list(table(d$g)) }
analyze_block_62 <- function(d) { list(mean(d$x1)) }
analyze_block_63 <- function(d) { list(mean(d$x2)) }
analyze_block_64 <- function(d) { list(mean(d$x3, na.rm = TRUE)) }
analyze_block_65 <- function(d) { list(mean(d$y)) }
analyze_block_66 <- function(d) { list(sd(d$x1)) }
analyze_block_67 <- function(d) { list(sd(d$x2)) }
analyze_block_68 <- function(d) { list(sd(d$x3, na.rm = TRUE)) }
analyze_block_69 <- function(d) { list(sd(d$y)) }
analyze_block_70 <- function(d) { list(quantile(d$x1)) }
analyze_block_71 <- function(d) { list(quantile(d$x2)) }
analyze_block_72 <- function(d) { list(quantile(d$x3, na.rm = TRUE)) }
analyze_block_73 <- function(d) { list(quantile(d$y)) }
analyze_block_74 <- function(d) { list(hist(d$x1)) }
analyze_block_75 <- function(d) { list(hist(d$x2)) }
analyze_block_76 <- function(d) { list(hist(d$x3, na.rm = TRUE)) }
analyze_block_77 <- function(d) { list(hist(d$y)) }
analyze_block_78 <- function(d) { list(plot(d$x1, d$y)) }
analyze_block_79 <- function(d) { list(plot(d$x2, d$y)) }
analyze_block_80 <- function(d) { list(plot(d$x3, d$y)) }
analyze_block_81 <- function(d) { list(boxplot(d$y ~ d$g)) }
analyze_block_82 <- function(d) { list(lm(y ~ x1, data = d)) }
analyze_block_83 <- function(d) { list(lm(y ~ x2, data = d)) }
analyze_block_84 <- function(d) { list(lm(y ~ x3, data = d)) }
analyze_block_85 <- function(d) { list(lm(y ~ x1 + x2, data = d)) }
analyze_block_86 <- function(d) { list(lm(y ~ x1 + x3, data = d)) }
analyze_block_87 <- function(d) { list(lm(y ~ x2 + x3, data = d)) }
analyze_block_88 <- function(d) { list(lm(y ~ x1 + x2 + x3, data = d)) }
analyze_block_89 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g, data = d))
}
analyze_block_90 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x1, data = d))
}
analyze_block_91 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x2, data = d))
}
analyze_block_92 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x3, data = d))
}
analyze_block_93 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x1 + x2, data = d))
}
analyze_block_94 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x1 + x3, data = d))
}
analyze_block_95 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x2 + x3, data = d))
}
analyze_block_96 <- function(d) {
  d$g <- as.factor(d$g)
  list(lm(y ~ g + x1 + x2 + x3, data = d))
}
analyze_block_97 <- function(d) { list(aggregate(y ~ g, data = d, FUN = mean)) }
analyze_block_98 <- function(d) { list(aggregate(x1 ~ g, data = d, FUN = mean)) }
analyze_block_99 <- function(d) { list(aggregate(x2 ~ g, data = d, FUN = mean)) }
analyze_block_100 <- function(d) { list(aggregate(x3 ~ g, data = d, FUN = mean)) }

# ---- main ----
d <- make_data()

results <- list()
for (i in 1:100) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

print(results)
