# ---- data generation ----
make_data <- function(n_obs = 1e3) {
  set.seed(42)
  d <- data.frame(
    x1 = rnorm(n_obs),
    x2 = rnorm(n_obs),
    y = rnorm(n_obs, mean = 0.5 * (x1 + x2))
  )
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # Original code for block 1
}

analyze_block_2 <- function(d) {
  # Original code for block 2
}

analyze_block_3 <- function(d) {
  # Original code for block 3
}

# ... (other blocks remain unchanged)

analyze_block_60 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- d$x1 / sd(d$x1)
  return(list(sdz = sd(z_x1)))
}

analyze_block_61 <- function(d) {
  # Count observations with x1 > 1
  count <- sum(d$x1 > 1, na.rm = TRUE)
  return(list(count = count))
}

# ... (other blocks remain unchanged)

analyze_block_95 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z_x1 <- d$x1 / sd(d$x1)
  return(list(sdz = sd(z_x1)))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other results remain unchanged)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
# ... (other results remain unchanged)
res_95 <- analyze_block_95(d)

# Print the results for verification
print(res_60)  # Should show sdz == 1
print(res_61)  # Should show count of observations with x1 > 1
