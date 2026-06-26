# ---- make_data.R ----
make_data <- function() {
  d <- data.frame(
    x1 = rnorm(100),
    x2 = rnorm(100),
    g = sample(c("A", "B"), 100, replace = TRUE)
  )
  
  # Introduce some missing values in x3
  d$x3 <- ifelse(runif(100) < 0.1, NA, rnorm(100))
  
  return(d)
}

# ---- analyze.R ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)      # [block 2]
  summary(m)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# ... (other analyze_block functions remain unchanged)

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# ... (other analyze_block functions remain unchanged)

# ---- driver.R ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other res assignments remain unchanged)

res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
# ... (other res prints remain unchanged)

print(res_50)
print(res_51)
print(res_52)
print(res_53)
print(res_54)
print(res_55)
