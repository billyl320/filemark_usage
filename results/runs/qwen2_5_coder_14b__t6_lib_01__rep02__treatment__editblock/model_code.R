# ---- data generation ----
make_data <- function() {
  set.seed(42)
  
  # Generate x1, x2, and g
  n <- 1000
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  g <- sample(c("A", "B"), size = n, replace = TRUE, prob = c(0.6, 0.4))
  
  # Generate y based on the model
  beta0 <- 10
  beta1 <- 2
  beta2 <- -1
  sigma <- 5
  epsilon <- rnorm(n, mean = 0, sd = sigma)
  y <- beta0 + beta1 * x1 + beta2 * x2 + epsilon
  
  # Introduce NA values in x3
  x3 <- rnorm(n, mean = 40, sd = 8)
  x3[sample(1:n, size = n/10)] <- NA
  
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$y)
}

analyze_block_3 <- function(d) {
  var(d$x2)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_6 <- function(d) {
  sd(d$y)
}

analyze_block_7 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.5, 0.75))
}

analyze_block_8 <- function(d) {
  table(d$g)
}

analyze_block_9 <- function(d) {
  max(d$x1)
}

analyze_block_10 <- function(d) {
  min(d$x2)
}

analyze_block_11 <- function(d) {
  sum(d$x3, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  length(unique(d$g))
}

analyze_block_13 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_14 <- function(d) {
  var(d$x2[d$g == "B"])
}

analyze_block_15 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_16 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_17 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_18 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = 50, x2 = 30))
}

analyze_block_19 <- function(d) {
  confint(lm(y ~ x1 + x2, data = d))
}

analyze_block_20 <- function(d) {
  anova(lm(y ~ g, data = d))
}

analyze_block_21 <- function(d) {
  summary(aov(y ~ g, data = d))
}

analyze_block_22 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_23 <- function(d) {
  pairwise.t.test(d$y, d$g)
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x1^2), data = d))
}

analyze_block_25 <- function(d) {
  predict(lm(y ~ x1 + x2 + I(x1^2), data = d), newdata = data.frame(x1 = 50, x2 = 30))
}

analyze_block_26 <- function(d) {
  confint(lm(y ~ x1 + x2 + I(x1^2), data = d))
}

analyze_block_27 <- function(d) {
  anova(lm(y ~ x1 + x2 + I(x1^2), data = d))
}

analyze_block_28 <- function(d) {
  summary(aov(y ~ x1 + x2 + I(x1^2), data = d))
}

analyze_block_29 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_30 <- function(d) {
  pairwise.t.test(d$y, d$g)
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x2^2), data = d))
}

analyze_block_32 <- function(d) {
  predict(lm(y ~ x1 + x2 + I(x2^2), data = d), newdata = data.frame(x1 = 50, x2 = 30))
}

analyze_block_33 <- function(d) {
  confint(lm(y ~ x1 + x2 + I(x2^2), data = d))
}

analyze_block_34 <- function(d) {
  anova(lm(y ~ x1 + x2 + I(x2^2), data = d))
}

analyze_block_35 <- function(d) {
  summary(aov(y ~ x1 + x2 + I(x2^2), data = d))
}

analyze_block_36 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_37 <- function(d) {
  pairwise.t.test(d$y, d$g)
}

analyze_block_38 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d))
}

analyze_block_39 <- function(d) {
  predict(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d), newdata = data.frame(x1 = 50, x2 = 30))
}

analyze_block_40 <- function(d) {
  confint(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d))
}

analyze_block_41 <- function(d) {
  anova(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d))
}

analyze_block_42 <- function(d) {
  summary(aov(y ~ x1 + x2 + I(x1^2) + I(x2^2), data = d))
}

analyze_block_43 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_44 <- function(d) {
  pairwise.t.test(d$y, d$g)
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x1*x2), data = d))
}

analyze_block_46 <- function(d) {
  predict(lm(y ~ x1 + x2 + I(x1*x2), data = d), newdata = data.frame(x1 = 50, x2 = 30))
}

analyze_block_47 <- function(d) {
  confint(lm(y ~ x1 + x2 + I(x1*x2), data = d))
}

analyze_block_48 <- function(d) {
  anova(lm(y ~ x1 + x2 + I(x1*x2), data = d))
}

analyze_block_49 <- function(d) {
  summary(aov(y ~ x1 + x2 + I(x1*x2), data = d))
}

analyze_block_50 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_51 <- function(d) {
  pairwise.t.test(d$y, d$g)
}

analyze_block_52 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1*x2), data = d))
}

analyze_block_53 <- function(d) {
  predict(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1*x2), data = d), newdata = data.frame(x1 = 50, x2 = 30))
}

analyze_block_54 <- function(d) {
  confint(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1*x2), data = d))
}

analyze_block_55 <- function(d) {
  anova(lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1*x2), data = d))
}

analyze_block_56 <- function(d) {
  summary(aov(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1*x2), data = d))
}

analyze_block_57 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_58 <- function(d) {
  pairwise.t.test(d$y, d$g)
}

analyze_block_59 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x1^3), data = d))
}

analyze_block_60 <- function(d) {
  predict(lm(y ~ x1 + x2 + I(x1^3), data = d), newdata = data.frame(x1 = 50, x2 = 30))
}

analyze_block_61 <- function(d) {
  confint(lm(y ~ x1 + x2 + I(x1^3), data = d))
}

analyze_block_62 <- function(d) {
  anova(lm(y ~ x1 + x2 + I(x1^3), data = d))
}

analyze_block_63 <- function(d) {
  summary(aov(y ~ x1 + x2 + I(x1^3), data = d))
}

analyze_block_64 <- function(d) {
  t.test(y ~ g, data = d)
}

analyze_block_65 <- function(d) {
  pairwise.t.test(d$y, d$g)
}

# ---- driver code ----
d <- make_data()

results <- list()
for (i in 1:65) {
  func_name <- paste0("analyze_block_", i)
  results[[func_name]] <- do.call(func_name, list(d))
}

print(results)
