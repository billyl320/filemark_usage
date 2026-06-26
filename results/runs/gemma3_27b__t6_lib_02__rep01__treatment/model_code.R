# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2 + 3*x1 + 1.5*x2 + ifelse(g == "B", 2, 0) + rnorm(n, 0, 1)
  x3 <- rpois(n, 5)
  data.frame(x1, x2, g, y, x3)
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
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_7 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_8 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_9 <- function(d) {
  hist(d$y, breaks = 20)
}

analyze_block_10 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_11 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_12 <- function(d) {
  pairs(d[, c("x1", "x2", "y")])
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1, data = d)
  plot(m)
}

analyze_block_14 <- function(d) {
  qqnorm(d$y)
  qqline(d$y)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2 + g, data = d)
  summary(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1:x2, data = d)
  summary(m)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 0, x2 = 0))
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(fitted(m), residuals(m))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hist(residuals(m))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rsq <- summary(m)$r.squared
  rsq
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  adj_rsq <- summary(m)$adj.r.squared
  adj_rsq
}

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  vcov(m)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = d)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 0, x2 = 0))
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(fitted(m), residuals(m))
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hist(residuals(m))
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rsq <- summary(m)$r.squared
  rsq
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  gm
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  adj_rsq <- summary(m)$adj.r.squared
  adj_rsq
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  vcov(m)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the functions
results <- list()
for (i in 1:50) {
  results[[i]] <- analyze_block_i(d)
}
