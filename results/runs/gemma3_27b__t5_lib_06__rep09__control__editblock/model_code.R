# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5)
  x3[sample(1:n, 20)] <- NA
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  data.frame(x1, x2, x3, g, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  summary(d$x2)
}

analyze_block_3 <- function(d) {
  summary(d$x3)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  summary(d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_7 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_8 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_9 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_10 <- function(d) {
  tapply(d$y, d$g, sd)
}

analyze_block_11 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_12 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_13 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_14 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_15 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_16 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_17 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_18 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_19 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_23 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_24 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_25 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_26 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_27 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_28 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_29 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_30 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_31 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_32 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_33 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_34 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_35 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_36 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_37 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_39 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_40 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_41 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_43 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_44 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_45 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_46 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_47 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_48 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_49 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_50 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_51 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_52 <- function(d) {
  # Compute group means of y by g (mean, not median)
  tapply(d$y, d$g, mean)
}

analyze_block_53 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_54 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_55 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run the analyses
results <- list()
for (i in 1:55) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:55) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
#   cat("\n")
# }
