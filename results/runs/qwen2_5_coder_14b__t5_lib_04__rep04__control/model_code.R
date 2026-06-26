# ---- data generation ----

make_data <- function() {
  set.seed(42)
  n <- 500
  d <- data.frame(
    y = rnorm(n, mean = 10, sd = 3),
    x1 = rnorm(n, mean = 50, sd = 10),
    x2 = runif(n, min = 0, max = 100),
    g = sample(letters[1:4], n, replace = TRUE)
  )
  
  # Introduce some missing values in x3
  d$x3 <- rnorm(n, mean = 20, sd = 5)
  d$x3[sample(1:n, size = floor(0.2 * n))] <- NA
  
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # No changes needed
}

analyze_block_2 <- function(d) {
  # No changes needed
}

# ... (other analyze_block functions remain unchanged)

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_55 <- function(d) {
  # No changes needed
}

# ---- driver ----

set.seed(42)
d <- make_data()

# Standardize x1 by dividing by sd(x1)
d$x1 <- d$x1 / sd(d$x1)

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other res assignments remain unchanged)
res_34 <- analyze_block_34(d)
# ... (other res assignments remain unchanged)
res_53 <- analyze_block_53(d)
# ... (other res assignments remain unchanged)
res_55 <- analyze_block_55(d)

# Print results for verification
print(res_34)
print(res_53)
