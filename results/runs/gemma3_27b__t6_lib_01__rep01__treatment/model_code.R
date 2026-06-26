# ---- functions ----

make_data <- function() {
  n <- 200
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    x4 = rnorm(n)
  )
  d$y <- 2*d$x1 + d$x2 - 0.5*d$x3 + rnorm(n, sd = 0.5)
  d$g <- sample(c("A", "B", "C"), n, replace = TRUE)
  d$x3[sample(1:n, 20)] <- NA  # Introduce some missing data
  return(d)
}

analyze_block_1 <- function(d) {
  summary(d)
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
  mean(d$x1, na.rm = TRUE)
}

analyze_block_6 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_7 <- function(d) {
  mean(d$y[d$g == "A"], na.rm = TRUE)
}

analyze_block_8 <- function(d) {
  median(d$x2)
}

analyze_block_9 <- function(d) {
  range(d$x4)
}

analyze_block_10 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_11 <- function(d) {
  hist(d$x1)
}

analyze_block_12 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_13 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_14 <- function(d) {
  nrow(d)
}

analyze_block_15 <- function(d) {
  ncol(d)
}

analyze_block_16 <- function(d) {
  names(d)
}

analyze_block_17 <- function(d) {
  class(d$y)
}

analyze_block_18 <- function(d) {
  length(unique(d$g))
}

analyze_block_19 <- function(d) {
  d$x1[1:5]
}

analyze_block_20 <- function(d) {
  d$y[d$g == "B"]
}

analyze_block_21 <- function(d) {
  d$x2[!is.na(d$x3)]
}

analyze_block_22 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  sd(d$y)
}

analyze_block_24 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_25 <- function(d) {
  table(d$g)
}

analyze_block_26 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_27 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_28 <- function(d) {
  mean(d$y[d$g == "A"], na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  median(d$x2)
}

analyze_block_30 <- function(d) {
  range(d$x4)
}

analyze_block_31 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_32 <- function(d) {
  hist(d$x1)
}

analyze_block_33 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_34 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  return(cnt)
}

analyze_block_36 <- function(d) {
  summary(d$x2)
}

analyze_block_37 <- function(d) {
  d$x4[d$g == "C"]
}

analyze_block_38 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_39 <- function(d) {
  sd(d$x4)
}

analyze_block_40 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_41 <- function(d) {
  table(d$g)
}

analyze_block_42 <- function(d) {
  mean(d$x1[d$g == "B"], na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_44 <- function(d) {
  range(d$x1)
}

analyze_block_45 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_46 <- function(d) {
  hist(d$x2)
}

analyze_block_47 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 48]
  return(gm)
}

analyze_block_49 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_50 <- function(d) {
  nrow(d)
}

analyze_block_51 <- function(d) {
  ncol(d)
}

analyze_block_52 <- function(d) {
  names(d)
}

analyze_block_53 <- function(d) {
  class(d$y)
}

analyze_block_54 <- function(d) {
  length(unique(d$g))
}

analyze_block_55 <- function(d) {
  d$x1[1:5]
}

analyze_block_56 <- function(d) {
  d$y[d$g == "B"]
}

analyze_block_57 <- function(d) {
  d$x2[!is.na(d$x3)]
}

analyze_block_58 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_59 <- function(d) {
  sd(d$y)
}

analyze_block_60 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_61 <- function(d) {
  table(d$g)
}

analyze_block_62 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_63 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_64 <- function(d) {
  mean(d$y[d$g == "A"], na.rm = TRUE)
}

analyze_block_65 <- function(d) {
  median(d$x2)
}

analyze_block_66 <- function(d) {
  range(d$x4)
}

analyze_block_67 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_68 <- function(d) {
  hist(d$x1)
}

analyze_block_69 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_70 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  coef(m)
}

analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  residuals(m)
}

analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  rsq <- summary(m)$r.squared
  return(rsq)
}

analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  plot(m)
}

analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  predict(m, newdata = d[1:10, ])
}

analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  confint(m)
}

analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  plot(fitted(m), residuals(m))
}

analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

# ---- main ----

set.seed(123)
d <- make_data()

# Run all analyses
results <- list()
for (i in 1:80) {
  results[[i]] <- analyze_block_i(d)
}

# Print some results (optional)
print(results[[1]])
print(results[[2]])
print(results[[35]])
print(results[[48]])
print(results[[71]])
