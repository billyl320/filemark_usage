# ---- make_data.R ----

make_data <- function() {
  n <- sample(10:20, size = 1)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n) # linear model with noise
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  d <- data.frame(x1, x2, y, g)
  
  # Introduce missing values in x3
  x3 <- rnorm(n)
  x3[sample(1:n, size = floor(0.2 * n))] <- NA
  d$x3 <- x3
  
  return(d)
}

# ---- analyze_blocks.R ----

# ---- block 1 ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 2 ----
analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardize by SD
  return(z)
}

# ---- block 3 ----
analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # Handle NA values
  sdv <- sd(d$x3, na.rm = TRUE)
  range_val <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, range_val = range_val))
}

# ---- block 4 ----
analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 5 ----
analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # Handle NA values
  sdv <- sd(d$x3, na.rm = TRUE)
  range_val <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, range_val = range_val))
}

# ---- block 6 ----
analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 7 ----
analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 8 ----
analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 9 ----
analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 10 ----
analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 11 ----
analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 12 ----
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 13 ----
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 14 ----
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 15 ----
analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 16 ----
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 17 ----
analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 18 ----
analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 19 ----
analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 20 ----
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 21 ----
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 22 ----
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 23 ----
analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 24 ----
analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 25 ----
analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 26 ----
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 27 ----
analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 28 ----
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 29 ----
analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 30 ----
analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 31 ----
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 32 ----
analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 33 ----
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 34 ----
analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 35 ----
analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 36 ----
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 37 ----
analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 38 ----
analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 39 ----
analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 40 ----
analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 41 ----
analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 42 ----
analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 43 ----
analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 44 ----
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Include both predictors
  summary(m)
}

# ---- block 45 ----
analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 46 ----
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 47 ----
analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 48 ----
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 49 ----
analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- block 50 ----
analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- seed.R ----

set.seed(42)

# ---- main.R ----

d <- make_data()

res_list <- list()
for (i in 1:50) {
  func_name <- paste0("analyze_block_", i)
  res_list[[func_name]] <- do.call(func_name, list(d))
}

print(res_list)
