堬```r
# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 3*x2 - 1*x3 + rnorm(n)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  hist(d$y)
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_6 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_7 <- function(d) {
  mean(d$y)
}

analyze_block_8 <- function(d) {
  sd(d$y)
}

analyze_block_9 <- function(d) {
  table(d$g)
}

analyze_block_10 <- function(d) {
  range(d$y)
}

analyze_block_11 <- function(d) {
  quantile(d$y)
}

analyze_block_12 <- function(d) {
  summary(d$g)
}

analyze_block_13 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_14 <- function(d) {
  pairs(d[, c("x1", "x2", "y")])
}

analyze_block_15 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_16 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = g, y = y, fill = g)) + geom_boxplot()
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hist(residuals(m))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  AIC(m)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  R2(m)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sd(z)
}

analyze_block_26 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_28 <- function(d) {
  d$x3_imputed <- ifelse(is.na(d$x3), mean(d$x3, na.rm = TRUE), d$x3)
  m <- lm(y ~ x1 + x2 + x3_imputed, data = d)
  summary(m)
}

analyze_block_29 <- function(d) {
  library(mice)
  imputed_data <- mice(d, m = 5, method = 'pmm', maxit = 50)
  completed_data <- complete(imputed_data, 1)
  m <- lm(y ~ x1 + x2 + x3, data = completed_data)
  summary(m)
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 30]
  sd(z)
}

analyze_block_31 <- function(d) {
  table(is.na(d$x3))
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_34 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_35 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_36 <- function(d) {
  mean(d$y)
}

analyze_block_37 <- function(d) {
  sd(d$y)
}

analyze_block_38 <- function(d) {
  table(d$g)
}

analyze_block_39 <- function(d) {
  range(d$y)
}

analyze_block_40 <- function(d) {
  quantile(d$y)
}

analyze_block_41 <- function(d) {
  summary(d$g)
}

analyze_block_42 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_43 <- function(d) {
  pairs(d[, c("x1", "x2", "y")])
}

analyze_block_44 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_45 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = g, y = y, fill = g)) + geom_boxplot()
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hist(residuals(m))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sd(z)
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  AIC(m)
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  R2(m)
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run the analyses
results <- list()
for (i in 1:55) {
  results[[i]] <- analyze_block_i(d)
}
```
