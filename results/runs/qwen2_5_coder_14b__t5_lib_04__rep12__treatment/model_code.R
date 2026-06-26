# ---- seed.R ----

set.seed(42)
d <- make_data()

# Function to create data
make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analyze.R ----

# Block 1: Standardize x1
analyze_block_1 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected from var to sd
  list(z = z)
}

# Block 2: Linear model with both predictors
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 3: Count x1 > 1
analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 4: Linear model with both predictors
analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 5: Count x1 > 1
analyze_block_5 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 6: Linear model with both predictors
analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 7: Count x1 > 1
analyze_block_7 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 8: Linear model with both predictors
analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 9: Count x1 > 1
analyze_block_9 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 10: Linear model with both predictors
analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 11: Count x1 > 1
analyze_block_11 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 12: Linear model with both predictors
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 13: Count x1 > 1
analyze_block_13 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 14: Linear model with both predictors
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 15: Count x1 > 1
analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 16: Linear model with both predictors
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 17: Count x1 > 1
analyze_block_17 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 18: Linear model with both predictors
analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 19: Count x1 > 1
analyze_block_19 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 20: Linear model with both predictors
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 21: Count x1 > 1
analyze_block_21 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 22: Linear model with both predictors
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 23: Count x1 > 1
analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 24: Linear model with both predictors
analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 25: Count x1 > 1
analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 26: Linear model with both predictors
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 27: Count x1 > 1
analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 28: Linear model with both predictors
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 29: Count x1 > 1
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 30: Linear model with both predictors
analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 31: Count x1 > 1
analyze_block_31 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 32: Linear model with both predictors
analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 33: Count x1 > 1
analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 34: Linear model with both predictors
analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 35: Count x1 > 1
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 36: Linear model with both predictors
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 37: Count x1 > 1
analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 38: Linear model with both predictors
analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 39: Count x1 > 1
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 40: Linear model with both predictors
analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 41: Count x1 > 1
analyze_block_41 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 42: Linear model with both predictors
analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 43: Count x1 > 1
analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 44: Linear model with both predictors
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 45: Count x1 > 1
analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 46: Linear model with both predictors
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 47: Count x1 > 1
analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 48: Linear model with both predictors
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# Block 49: Count x1 > 1
analyze_block_49 <- function(d) {
  cnt <- sum(d$x1 > 1) # Corrected from 0 to 1
  list(count = cnt)
}

# Block 50: Linear model with both predictors
analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # Added x2 to the model
  summary(m)
}

# ---- driver.R ----

# Driver script to run all analysis blocks
res_list <- list()

for (i in 1:50) {
  block_name <- paste0("analyze_block_", i)
  res_list[[block_name]] <- do.call(block_name, list(d))
}

# Print results
print(res_list)
