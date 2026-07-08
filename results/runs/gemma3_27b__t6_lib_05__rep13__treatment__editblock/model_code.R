# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$r.squared
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$r.squared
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
  sd(d$x1)
}

analyze_block_8 <- function(d) {
  sd(d$x2)
}

analyze_block_9 <- function(d) {
  sd(d$x3)
}

analyze_block_10 <- function(d) {
  mean(d$y)
}

analyze_block_11 <- function(d) {
  median(d$y)
}

analyze_block_12 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_13 <- function(d) {
  quantile(d$y, 0.75)
}

analyze_block_14 <- function(d) {
  hist(d$y)
}

analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: use sd instead of var
  mean(z)
}

analyze_block_16 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2) # Corrected: use sd instead of var
  mean(z)
}

analyze_block_17 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3) # Corrected: use sd instead of var
  mean(z)
}

analyze_block_18 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_19 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_20 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1, data = d)
  coef(m)[1]
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1, data = d)
  coef(m)[2]
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)[1]
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)[2]
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)[3]
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: use sd instead of var
  sd(z)
}

analyze_block_27 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2) # Corrected: use sd instead of var
  sd(z)
}

analyze_block_28 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3) # Corrected: use sd instead of var
  sd(z)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$adjusted.r.squared
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$fstatistic[1]
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$fstatistic[2]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$fstatistic[3]
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  confint(m)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  predict(m, newdata = d)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  residuals(m)
}

analyze_block_42 <- function(d) {
  plot(fitted(lm(y ~ x1 + x2 + x3, data = d)), residuals(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_43 <- function(d) {
  qqnorm(residuals(lm(y ~ x1 + x2 + x3, data = d)))
  qqline(residuals(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[1, 3]
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2, 3]
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3, 3]
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4, 3]
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1, data = d)
  predict(m, newdata = d)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = d)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  predict(m, newdata = d)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Corrected block 1
m <- lm(y ~ x1, data = d)
r_squared_1 <- summary(m)$r.squared

# Corrected block 2
m <- lm(y ~ x1 + x2, data = d)
r_squared_2 <- summary(m)$r.squared

# Corrected block 3
m <- lm(y ~ x1 + x2 + x3, data = d)
r_squared_3 <- summary(m)$r.squared

# Corrected block 4
cor_1y <- cor(d$x1, d$y)

# Corrected block 5
cor_2y <- cor(d$x2, d$y)

# Corrected block 6
cor_3y <- cor(d$x3, d$y)

# Corrected block 7
sd_x1 <- sd(d$x1)

# Corrected block 8
sd_x2 <- sd(d$x2)

# Corrected block 9
sd_x3 <- sd(d$x3)

# Corrected block 10
mean_y <- mean(d$y)

# Corrected block 11
median_y <- median(d$y)

# Corrected block 12
q25_y <- quantile(d$y, 0.25)

# Corrected block 13
q75_y <- quantile(d$y, 0.75)

# Corrected block 15
z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
mean_z_x1 <- mean(z_x1)

# Corrected block 16
z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
mean_z_x2 <- mean(z_x2)

# Corrected block 17
z_x3 <- (d$x3 - mean(d$x3)) / sd(d$x3)
mean_z_x3 <- mean(z_x3)

# Corrected block 26
z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
sd_z_x1 <- sd(z_x1)

# Corrected block 27
z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
sd_z_x2 <- sd(z_x2)

# Corrected block 28
z_x3 <- (d$x3 - mean(d$x3)) / sd(d$x3)
sd_z_x3 <- sd(z_x3)

# Corrected block 73
mu_x3 <- mean(d$x3)

# Corrected block 74
cnt_x3 <- sum(d$x3 > mu_x3)
