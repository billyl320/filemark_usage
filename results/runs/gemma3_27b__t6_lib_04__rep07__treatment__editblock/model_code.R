# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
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
  tapply(d$y, d$g, mean)
}

analyze_block_6 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_7 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_8 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients
}

analyze_block_10 <- function(d) {
  hist(d$y)
}

analyze_block_11 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_12 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_13 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_14 <- function(d) {
  mean(d$y[d$g == "A"])
}

analyze_block_15 <- function(d) {
  mean(d$y[d$g == "B"])
}

analyze_block_16 <- function(d) {
  mean(d$y[d$g == "C"])
}

analyze_block_17 <- function(d) {
  sd(d$y[d$g == "A"])
}

analyze_block_18 <- function(d) {
  sd(d$y[d$g == "B"])
}

analyze_block_19 <- function(d) {
  sd(d$y[d$g == "C"])
}

analyze_block_20 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_21 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_22 <- function(d) {
  lm(y ~ x1 * x2, data = d)
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x1 * x2, data = d))$coefficients
}

analyze_block_24 <- function(d) {
  plot(lm(y ~ x1 * x2, data = d))
}

analyze_block_25 <- function(d) {
  d$x1_sq <- d$x1^2
  lm(y ~ x1 + x1_sq, data = d)
}

analyze_block_26 <- function(d) {
  d$x2_sq <- d$x2^2
  lm(y ~ x2 + x2_sq, data = d)
}

analyze_block_27 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  lm(y ~ x1 + x2 + x1_x2, data = d)
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x1 + x2 + x1_x2, data = d))$coefficients
}

analyze_block_29 <- function(d) {
  d$x1_sq <- d$x1^2
  d$x2_sq <- d$x2^2
  lm(y ~ x1 + x2 + x1_sq + x2_sq, data = d)
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1 + x2 + x1_sq + x2_sq, data = d))$coefficients
}

analyze_block_31 <- function(d) {
  plot(lm(y ~ x1 + x2 + x1_sq + x2_sq, data = d))
}

analyze_block_32 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_33 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_34 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2, data = d)
}

analyze_block_35 <- function(d) {
  lm(y ~ x1 + x2 + x1^2 + x2^2, data = d)
}

analyze_block_36 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2, data = d)
}

analyze_block_37 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3, data = d)
}

analyze_block_38 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4, data = d)
}

analyze_block_39 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5, data = d)
}

analyze_block_40 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5 + x1^6 + x2^6, data = d)
}

analyze_block_41 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5 + x1^6 + x2^6 + x1^7 + x2^7, data = d)
}

analyze_block_42 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5 + x1^6 + x2^6 + x1^7 + x2^7 + x1^8 + x2^8, data = d)
}

analyze_block_43 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5 + x1^6 + x2^6 + x1^7 + x2^7 + x1^8 + x2^8 + x1^9 + x2^9, data = d)
}

analyze_block_44 <- function(d) {
  lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5 + x1^6 + x2^6 + x1^7 + x2^7 + x1^8 + x2^8 + x1^9 + x2^9 + x1^10 + x2^10, data = d)
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5 + x1^6 + x2^6 + x1^7 + x2^7 + x1^8 + x2^8 + x1^9 + x2^9 + x1^10 + x2^10, data = d))$coefficients
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5 + x1^6 + x2^6 + x1^7 + x2^7 + x1^8 + x2^8 + x1^9 + x2^9 + x1^10 + x2^10, data = d))
}

analyze_block_47 <- function(d) {
  plot(lm(y ~ x1 + x2 + x1*x2 + x1^2 + x2^2 + x1^3 + x2^3 + x1^4 + x2^4 + x1^5 + x2^5 + x1^6 + x2^6 + x1^7 + x2^7 + x1^8 + x2^8 + x1^9 + x2^9 + x1^10 + x2^10, data = d))
}

analyze_block_48 <- function(d) {
  sum(d$y > 0)
}

analyze_block_49 <- function(d) {
  sum(d$y < 0)
}

analyze_block_50 <- function(d) {
  mean(d$y)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run all analyses
results <- list()
for (i in 1:50) {
  results[[i]] <- analyze_block_i(d)
}

# Print results
for (i in 1:50) {
  cat("Block", i, ":\n")
  print(results[[i]])
  cat("\n")
}

# Corrected analyze_block_5
analyze_block_5 <- function(d) {
  tapply(d$y, d$g, mean)
}

# Corrected analyze_block_20
analyze_block_20 <- function(d) {
  cor(d$x1, d$y)
}

# Corrected analyze_block_27
analyze_block_27 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  lm(y ~ x1 + x2 + x1_x2, data = d)
}

# Corrected analyze_block_33
analyze_block_33 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

# Corrected analyze_block_48
analyze_block_48 <- function(d) {
  sum(d$y > 0)
}

# Corrected analyze_block_49
analyze_block_49 <- function(d) {
  sum(d$y < 0)
}

# Corrected analyze_block_50
analyze_block_50 <- function(d) {
  mean(d$y)
}

# Corrected analyze_block_7
analyze_block_7 <- function(d) {
  lm(y ~ x2, data = d)
}

# Corrected analyze_block_1
analyze_block_1 <- function(d) {
  summary(d$y)
}

# Corrected analyze_block_2
analyze_block_2 <- function(d) {
  sd(d$y)
}

# Corrected analyze_block_3
analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

# Corrected analyze_block_4
analyze_block_4 <- function(d) {
  table(d$g)
}

# Corrected analyze_block_6
analyze_block_6 <- function(d) {
  lm(y ~ x1, data = d)
}

# Corrected analyze_block_9
analyze_block_9 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients
}

# Corrected analyze_block_10
analyze_block_10 <- function(d) {
  hist(d$y)
}

# Corrected analyze_block_11
analyze_block_11 <- function(d) {
  plot(d$x1, d$y)
}

# Corrected analyze_block_12
analyze_block_12 <- function(d) {
  plot(d$x2, d$y)
}

# Corrected analyze_block_13
analyze_block_13 <- function(d) {
  boxplot(y ~ g, data = d)
}

# Corrected analyze_block_14
analyze_block_14 <- function(d) {
  mean(d$y[d$g == "A"])
}

# Corrected analyze_block_15
analyze_block_15 <- function(d) {
  mean(d$y[d$g == "B"])
}

# Corrected analyze_block_16
analyze_block_16 <- function(d) {
  mean(d$y[d$g == "C"])
}

# Corrected analyze_block_17
analyze_block_17 <- function(d) {
  sd(d$y[d$g == "A"])
}

# Corrected analyze_block_18
analyze_block_18 <- function(d) {
  sd(d$y[d$g == "B"])
}

# Corrected analyze_block_19
analyze_block_19 <- function(d) {
  sd(d$y[d$g == "C"])
}
