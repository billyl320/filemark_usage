# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 1)
  x3[sample(1:n, 20)] <- NA
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_9 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_14 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  mean(d$y)
}

analyze_block_17 <- function(d) {
  median(d$y)
}

analyze_block_18 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.75))
}

analyze_block_19 <- function(d) {
  range(d$y)
}

analyze_block_20 <- function(d) {
  table(d$x1 > 0)
}

analyze_block_21 <- function(d) {
  table(d$x2 > 0)
}

analyze_block_22 <- function(d) {
  table(d$x3 > 0)
}

analyze_block_23 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_24 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_25 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_26 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_27 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_28 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_29 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1, data = d))$r.squared
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x2, data = d))$r.squared
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x3, data = d))$r.squared
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$r.squared
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))$r.squared
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))$r.squared
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$r.squared
}

analyze_block_37 <- function(d) {
  plot(lm(y ~ x1, data = d))
}

analyze_block_38 <- function(d) {
  plot(lm(y ~ x2, data = d))
}

analyze_block_39 <- function(d) {
  plot(lm(y ~ x3, data = d))
}

analyze_block_40 <- function(d) {
  plot(lm(y ~ x1 + x2, data = d))
}

analyze_block_41 <- function(d) {
  plot(lm(y ~ x1 + x3, data = d))
}

analyze_block_42 <- function(d) {
  plot(lm(y ~ x2 + x3, data = d))
}

analyze_block_43 <- function(d) {
  plot(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_44 <- function(d) {
  predict(lm(y ~ x1, data = d), newdata = data.frame(x1 = 1))
}

analyze_block_45 <- function(d) {
  predict(lm(y ~ x2, data = d), newdata = data.frame(x2 = 1))
}

analyze_block_46 <- function(d) {
  predict(lm(y ~ x3, data = d), newdata = data.frame(x3 = 1))
}

analyze_block_47 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_48 <- function(d) {
  predict(lm(y ~ x1 + x3, data = d), newdata = data.frame(x1 = 1, x3 = 1))
}

analyze_block_49 <- function(d) {
  predict(lm(y ~ x2 + x3, data = d), newdata = data.frame(x2 = 1, x3 = 1))
}

analyze_block_50 <- function(d) {
  predict(lm(y ~ x1 + x2 + x3, data = d), newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_51 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_52 <- function(d) {
  d$x2_std <- (d$x2 - mean(d$x2)) / sd(d$x2)
  summary(d$x2_std)
}

analyze_block_53 <- function(d) {
  d$x3_std <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  summary(d$x3_std)
}

analyze_block_54 <- function(d) {
  cor(d$x1_std, d$y)
}

analyze_block_55 <- function(d) {
  cor(d$x2_std, d$y)
}

analyze_block_56 <- function(d) {
  cor(d$x3_std, d$y, use = "complete.obs")
}

analyze_block_57 <- function(d) {
  lm(y ~ x1_std, data = d)
}

analyze_block_58 <- function(d) {
  lm(y ~ x2_std, data = d)
}

analyze_block_59 <- function(d) {
  lm(y ~ x3_std, data = d)
}

analyze_block_60 <- function(d) {
  lm(y ~ x1_std + x2_std, data = d)
}

# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 1)
  x3[sample(1:n, 20)] <- NA
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_9 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_14 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  mean(d$y)
}

analyze_block_17 <- function(d) {
  median(d$y)
}

analyze_block_18 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.75))
}

analyze_block_19 <- function(d) {
  range(d$y)
}

analyze_block_20 <- function(d) {
  table(d$x1 > 0)
}

analyze_block_21 <- function(d) {
  table(d$x2 > 0)
}

analyze_block_22 <- function(d) {
  table(d$x3 > 0)
}

analyze_block_23 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_24 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_25 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_26 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_27 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_28 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_29 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1, data = d))$r.squared
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x2, data = d))$r.squared
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x3, data = d))$r.squared
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$r.squared
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))$r.squared
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))$r.squared
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$r.squared
}

analyze_block_37 <- function(d) {
  plot(lm(y ~ x1, data = d))
}

analyze_block_38 <- function(d) {
  plot(lm(y ~ x2, data = d))
}

analyze_block_39 <- function(d) {
  plot(lm(y ~ x3, data = d))
}

analyze_block_40 <- function(d) {
  plot(lm(y ~ x1 + x2, data = d))
}

analyze_block_41 <- function(d) {
  plot(lm(y ~ x1 + x3, data = d))
}

analyze_block_42 <- function(d) {
  plot(lm(y ~ x2 + x3, data = d))
}

analyze_block_43 <- function(d) {
  plot(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_44 <- function(d) {
  predict(lm(y ~ x1, data = d), newdata = data.frame(x1 = 1))
}

analyze_block_45 <- function(d) {
  predict(lm(y ~ x2, data = d), newdata = data.frame(x2 = 1))
}

analyze_block_46 <- function(d) {
  predict(lm(y ~ x3, data = d), newdata = data.frame(x3 = 1))
}

analyze_block_47 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_48 <- function(d) {
  predict(lm(y ~ x1 + x3, data = d), newdata = data.frame(x1 = 1, x3 = 1))
}

analyze_block_49 <- function(d) {
  predict(lm(y ~ x2 + x3, data = d), newdata = data.frame(x2 = 1, x3 = 1))
}

analyze_block_50 <- function(d) {
  predict(lm(y ~ x1 + x2 + x3, data = d), newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_51 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_52 <- function(d) {
  d$x2_std <- (d$x2 - mean(d$x2)) / sd(d$x2)
  summary(d$x2_std)
}

analyze_block_53 <- function(d) {
  d$x3_std <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
  summary(d$x3_std)
}

analyze_block_54 <- function(d) {
  cor(d$x1_std, d$y)
}

analyze_block_55 <- function(d) {
  cor(d$x2_std, d$y)
}

analyze_block_56 <- function(d) {
  cor(d$x3_std, d$y, use = "complete.obs")
}

analyze_block_57 <- function(d) {
  lm(y ~ x1_std + x2_std, data = d)
}

# Create data
data <- make_data()

# Run analyses
results <- list()
for (i in 1:57) {
  results[[i]] <- get(paste0("analyze_block_", i))(data)
}
