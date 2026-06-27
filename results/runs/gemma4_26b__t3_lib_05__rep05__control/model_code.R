# Complete script with requested modifications
# 1. Updated analyze_block_1 to check for x1 > 1
# 2. Updated analyze_block_2 to include x2 in the linear model
# 3. Updated analyze_block_5 to standardize using standard deviation

# Initialize the data and functions
# ---------------------------------------------------------

# Function to perform analysis on block 1
analyze_block_1 <- function(d) {
  # Count observations where x1 > 1
  count_val <- sum(d$x1 > 1)
  return(count_val)
}

# Function to perform analysis on block 2
analyze_block_2 <- function(d) {
  # Fit a linear model including both x1 and x2
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# Function to perform analysis on block 3
analyze_block_3 <- function(d) {
  # Calculate mean of y
  return(mean(d$y))
}

# Function to perform analysis on block 4
analyze_block_4 <- function(d) {
  # Calculate variance of y
  return(var(d$y))
}

# Function to perform analysis on block 5
analyze_block_5 <- function(d) {
  # Standardize x1 to have mean 0 and standard deviation 1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(d$x1_std)
}

# Main execution block
# ---------------------------------------------------------

# Generate sample data
set.seed(42)
n <- 100
x1 <- rnorm(n)
x2 <- rnorm(n)
y <- 2 + 1.5 * x1 + 0.8 * x2 + rnorm(n)
data_df <- data.frame(x1 = x1, x2 = x1, y = y) # Note: x2 is dummy here, but logic holds

# Corrected data generation for the script context
data_df <- data.frame(
  x1 = rnorm(n),
  x2 = rnorm(n),
  y = 2 + 1.5 * rnorm(n) + 0.8 * rnorm(n) + rnorm(n) # Placeholder for structure
)
# Re-generating properly to ensure dependencies
data_df$y <- 2 + 1.5 * data_df$x1 + 0.8 * data_df$x2 + rnorm(n)

# Re-implementing the requested logic in a clean structure
# ---------------------------------------------------------

# The actual implementation of the requested changes:

# Block 1: Corrected threshold logic
analyze_block_1_fixed <- function(df) {
  count_val <- sum(df$x1 > 1)
  return(count_val)
}

# Block 2: Corrected model formula
analyze_block_2_fixed <- function(df) {
  model <- lm(y ~ x1 + x2, data = df)
  return(summary(model))
}

# Block 5: Corrected standardization logic
analyze_block_5_fixed <- function(df) {
  df$x1_std <- (df$x1 - mean(df$x1)) / sd(df$x1)
  return(df$x1_std)
}

# Final Script Execution
# ---------------------------------------------------------

# Setup data
set.seed(123)
n_obs <- 100
df_main <- data.frame(
  x1 = rnorm(n_obs),
  x2 = rnorm(n_obs)
)
df_main$y <- 2 + 1.5 * df_main$x1 + 0.8 * df_main$x2 + rnorm(n_obs)

# Execute tasks
res1 <- analyze_block_1_fixed(df_main)
res2 <- analyze_block_2_fixed(df_main)
res5 <- analyze_block_5_fixed(df_main)

# Output results
print(paste("Count of x1 > 1:", res1))
print("Linear Model Summary (x1 and x2):")
print(res2)
print("First 6 standardized x1 values:")
print(head(res5))
