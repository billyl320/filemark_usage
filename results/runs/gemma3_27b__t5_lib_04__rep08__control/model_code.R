# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  mean(d$x2)
}

analyze_block_4 <- function(d) {
  sd(d$x2)
}

analyze_block_5 <- function(d) {
  table(d$x3)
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
  summary(lm(y ~ x1, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_14 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_15 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_16 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std) # Should be 1
}

analyze_block_17 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_18 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_19 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_22 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std) # Should be 1
}

analyze_block_23 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_28 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std) # Should be 1
}

analyze_block_29 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_34 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std) # Should be 1
}

analyze_block_35 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_37 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_38 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_40 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std) # Should be 1
}

analyze_block_41 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_42 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_43 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_44 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_46 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std) # Should be 1
}

analyze_block_47 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_48 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_49 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_50 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_51 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_52 <- function(d) {
  # Standardize x1
  x1_std <- d$x1 / sd(d$x1)
  sd(x1_std) # Should be 1
}

analyze_block_53 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run all analysis blocks
for (i in 1:55) {
  cat("Block", i, "\n")
  result <- get(paste0("analyze_block_", i))(d)
  print(result)
  cat("\n")
}
