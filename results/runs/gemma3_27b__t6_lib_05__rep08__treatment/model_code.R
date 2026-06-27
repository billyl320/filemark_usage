# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, sd = 0.5)
  d <- data.frame(x1, x2, x3, y)
  return(d)
}

analyze_block_1 <- function(d) {
  # Placeholder for block 1 analysis
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_2 <- function(d) {
  # Placeholder for block 2 analysis
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_3 <- function(d) {
  # Placeholder for block 3 analysis
  return(summary(lm(y ~ x3, data = d)))
}

analyze_block_4 <- function(d) {
  # Placeholder for block 4 analysis
  return(cor(d$x1, d$x2))
}

analyze_block_5 <- function(d) {
  # Placeholder for block 5 analysis
  return(cor(d$x1, d$x3))
}

analyze_block_6 <- function(d) {
  # Placeholder for block 6 analysis
  return(cor(d$x2, d$x3))
}

analyze_block_7 <- function(d) {
  # Placeholder for block 7 analysis
  return(mean(d$x1))
}

analyze_block_8 <- function(d) {
  # Placeholder for block 8 analysis
  return(mean(d$x2))
}

analyze_block_9 <- function(d) {
  # Placeholder for block 9 analysis
  return(mean(d$x3))
}

analyze_block_10 <- function(d) {
  # Placeholder for block 10 analysis
  return(sd(d$x1))
}

analyze_block_11 <- function(d) {
  # Placeholder for block 11 analysis
  return(sd(d$x2))
}

analyze_block_12 <- function(d) {
  # Placeholder for block 12 analysis
  return(sd(d$x3))
}

analyze_block_13 <- function(d) {
  # Placeholder for block 13 analysis
  return(summary(d$x1))
}

analyze_block_14 <- function(d) {
  # Placeholder for block 14 analysis
  return(summary(d$x2))
}

analyze_block_15 <- function(d) {
  # Placeholder for block 15 analysis
  return(summary(d$x3))
}

analyze_block_16 <- function(d) {
  # Placeholder for block 16 analysis
  return(table(d$x1 > 0))
}

analyze_block_17 <- function(d) {
  # Placeholder for block 17 analysis
  return(table(d$x2 > 0))
}

analyze_block_18 <- function(d) {
  # Placeholder for block 18 analysis
  return(table(d$x3 > 0))
}

analyze_block_19 <- function(d) {
  # Placeholder for block 19 analysis
  return(hist(d$x1))
}

analyze_block_20 <- function(d) {
  # Placeholder for block 20 analysis
  return(hist(d$x2))
}

analyze_block_21 <- function(d) {
  # Placeholder for block 21 analysis
  return(hist(d$x3))
}

analyze_block_22 <- function(d) {
  # Placeholder for block 22 analysis
  return(plot(d$x1, d$y))
}

analyze_block_23 <- function(d) {
  # Placeholder for block 23 analysis
  return(plot(d$x2, d$y))
}

analyze_block_24 <- function(d) {
  # Placeholder for block 24 analysis
  return(plot(d$x3, d$y))
}

analyze_block_25 <- function(d) {
  # Placeholder for block 25 analysis
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(summary(z))
}

analyze_block_26 <- function(d) {
  # Placeholder for block 26 analysis
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_27 <- function(d) {
  # Placeholder for block 27 analysis
  return(summary(lm(y ~ x1 + x3, data = d)))
}

analyze_block_28 <- function(d) {
  # Placeholder for block 28 analysis
  return(summary(lm(y ~ x2 + x3, data = d)))
}

analyze_block_29 <- function(d) {
  # Placeholder for block 29 analysis
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_30 <- function(d) {
  # Placeholder for block 30 analysis
  return(anova(lm(y ~ x1, data = d), lm(y ~ x1 + x2, data = d)))
}

analyze_block_31 <- function(d) {
  # Placeholder for block 31 analysis
  return(anova(lm(y ~ x1, data = d), lm(y ~ x1 + x3, data = d)))
}

analyze_block_32 <- function(d) {
  # Placeholder for block 32 analysis
  return(anova(lm(y ~ x2, data = d), lm(y ~ x2 + x3, data = d)))
}

analyze_block_33 <- function(d) {
  # Placeholder for block 33 analysis
  return(anova(lm(y ~ x1 + x2, data = d), lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_34 <- function(d) {
  # Placeholder for block 34 analysis
  return(predict(lm(y ~ x1 + x2, data = d), newdata = d))
}

analyze_block_35 <- function(d) {
  # Placeholder for block 35 analysis
  return(residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_36 <- function(d) {
  # Placeholder for block 36 analysis
  return(plot(fitted(lm(y ~ x1 + x2, data = d)), residuals(lm(y ~ x1 + x2, data = d))))
}

analyze_block_37 <- function(d) {
  # Placeholder for block 37 analysis
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(summary(z))
}

analyze_block_38 <- function(d) {
  # Placeholder for block 38 analysis
  return(mean(d$x1[d$x1 > 1]))
}

analyze_block_39 <- function(d) {
  # Placeholder for block 39 analysis
  return(mean(d$x2[d$x2 > 1]))
}

analyze_block_40 <- function(d) {
  # Placeholder for block 40 analysis
  return(mean(d$x3[d$x3 > 1]))
}

analyze_block_41 <- function(d) {
  # Placeholder for block 41 analysis
  return(sd(d$x1[d$x1 > 1]))
}

analyze_block_42 <- function(d) {
  # Placeholder for block 42 analysis
  return(sd(d$x2[d$x2 > 1]))
}

analyze_block_43 <- function(d) {
  # Placeholder for block 43 analysis
  return(sd(d$x3[d$x3 > 1]))
}

analyze_block_44 <- function(d) {
  # Placeholder for block 44 analysis
  return(summary(d$x1[d$x1 > 1]))
}

analyze_block_45 <- function(d) {
  # Placeholder for block 45 analysis
  return(summary(d$x2[d$x2 > 1]))
}

analyze_block_46 <- function(d) {
  # Placeholder for block 46 analysis
  return(summary(d$x3[d$x3 > 1]))
}

analyze_block_47 <- function(d) {
  # Placeholder for block 47 analysis
  return(hist(d$x1[d$x1 > 1]))
}

analyze_block_48 <- function(d) {
  # Placeholder for block 48 analysis
  return(hist(d$x2[d$x2 > 1]))
}

analyze_block_49 <- function(d) {
  # Placeholder for block 49 analysis
  return(hist(d$x3[d$x3 > 1]))
}

analyze_block_50 <- function(d) {
  # Placeholder for block 50 analysis
  return(plot(d$x1[d$x1 > 1], d$y[d$x1 > 1]))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply all analysis blocks
results <- list()
for (i in 1:50) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:50) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
#   print("---")
# }

# ---- specific fixes based on feedback ----
analyze_block_1 <- function(d) {
  # Placeholder for block 1 analysis
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_25 <- function(d) {
  # Placeholder for block 25 analysis
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(summary(z))
}

analyze_block_38 <- function(d) {
  # Placeholder for block 38 analysis
  return(mean(d$x1[d$x1 > 1]))
}

analyze_block_7 <- function(d) {
  # Placeholder for block 7 analysis
  return(mean(d$x1))
}

analyze_block_73 <- function(d) {
  # Placeholder for block 73 analysis
  return(mean(d$x3))
}
