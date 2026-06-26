# ---- functions ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    g = sample(letters[1:5], n, replace = TRUE)
  )
  d$y <- with(d, x1 + x2 + rnorm(n))
  
  # Introduce some missing values in x3
  d$x3[sample(1:n, 10)] <- NA
  
  return(d)
}

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

# ... (similar changes for blocks 2-49)

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

analyze_block_61 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ... (similar changes for blocks 71, 81, and 91)

analyze_block_62 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ... (similar changes for blocks 72, 82, and 92)

analyze_block_63 <- function(d) {
  sd(d$x1)
}

# ... (no changes needed for blocks 64-90)

analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (similar for blocks 3-50)
res_50 <- analyze_block_50(d)
res_61 <- analyze_block_61(d)
# ... (similar for blocks 71, 81, and 91)
res_62 <- analyze_block_62(d)
# ... (similar for blocks 72, 82, and 92)
res_63 <- analyze_block_63(d)
# ... (no changes needed for blocks 64-90)
res_95 <- analyze_block_95(d)

# Print results
print(res_1)
print(res_2)
# ... (similar for all results)
print(res_50)
print(res_61)
# ... (similar for blocks 71, 81, and 91)
print(res_62)
# ... (similar for blocks 72, 82, and 92)
print(res_63)
# ... (no changes needed for blocks 64-90)
print(res_95)
